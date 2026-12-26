import React, { useEffect, useRef, useState } from 'react';
import { InteractionManager, Pressable, StyleProp, Text, View, ViewStyle } from 'react-native';
import { getMapboxAccessToken, getMapboxStyleUrl } from '@/lib/config';

type MapboxModule = typeof import('@rnmapbox/maps');

let mapboxModule: MapboxModule | null = null;

function getMapbox(): MapboxModule {
  if (!mapboxModule) {
    // Keep native map binding evaluation off the directory's first render path.
    // eslint-disable-next-line @typescript-eslint/no-require-imports
    mapboxModule = require('@rnmapbox/maps') as MapboxModule;
    const token = getMapboxAccessToken();
    if (token) {
      void mapboxModule.default.setAccessToken(token);
    }
  }
  return mapboxModule;
}

export interface Region {
  latitude: number;
  longitude: number;
  latitudeDelta: number;
  longitudeDelta: number;
}

export interface MarkerProps {
  coordinate: { latitude: number; longitude: number };
  title?: string;
  description?: string;
  onPress?: () => void;
  /** Labels are expensive native views when hundreds of pins are visible. */
  showTitle?: boolean;
}

interface MapViewProps {
  style?: StyleProp<ViewStyle>;
  initialRegion?: Region;
  region?: Region;
  showsUserLocation?: boolean;
  onRegionChangeComplete?: (region: Region) => void;
  children?: React.ReactNode;
}

type Position = [number, number];

const DEFAULT_CENTER: Position = [-112.07, 33.45];
const DEFAULT_ZOOM = 11;

function deltaToZoom(delta: number): number {
  return Math.max(1, Math.min(22, Math.round(Math.log2(360 / Math.max(delta, 0.0001)))));
}

function regionsEqual(a: Region | null, b: Region | null): boolean {
  if (!a || !b) return false;
  const threshold = 0.0001;
  return (
    Math.abs(a.latitude - b.latitude) < threshold &&
    Math.abs(a.longitude - b.longitude) < threshold &&
    Math.abs(a.latitudeDelta - b.latitudeDelta) < threshold &&
    Math.abs(a.longitudeDelta - b.longitudeDelta) < threshold
  );
}

export function Marker({ coordinate, title, onPress, showTitle = true }: MarkerProps) {
  const position: Position = [coordinate.longitude, coordinate.latitude];
  const { MarkerView } = getMapbox();
  return (
    <MarkerView coordinate={position} anchor={{ x: 0.5, y: 1 }} allowOverlap>
      <Pressable onPress={onPress} accessibilityLabel={title} style={{ alignItems: 'center' }}>
        <View
          style={{
            width: 18,
            height: 18,
            borderRadius: 9,
            backgroundColor: '#ea580c',
            borderWidth: 2,
            borderColor: '#ffffff',
          }}
        />
        {title && showTitle ? (
          <Text
            style={{
              fontSize: 10,
              color: '#0f172a',
              backgroundColor: 'rgba(255,255,255,0.85)',
              borderRadius: 4,
              paddingHorizontal: 4,
              paddingVertical: 1,
              marginTop: 2,
              maxWidth: 120,
            }}
            numberOfLines={1}
          >
            {title}
          </Text>
        ) : null}
      </Pressable>
    </MarkerView>
  );
}

export default function MapView({
  style,
  initialRegion,
  region,
  showsUserLocation,
  onRegionChangeComplete,
  children,
}: MapViewProps) {
  // Native map construction and marker measurement are expensive. Let the
  // surrounding directory/list become interactive first, then swap the fixed
  // placeholder for the live map after the initial navigation interaction.
  const [mapReady, setMapReady] = useState(false);
  useEffect(() => {
    const task = InteractionManager.runAfterInteractions(() => {
      getMapbox();
      setMapReady(true);
    });
    return () => task.cancel();
  }, []);

  const initialCenter = initialRegion
    ? ([initialRegion.longitude, initialRegion.latitude] as Position)
    : DEFAULT_CENTER;
  const initialZoom = initialRegion ? deltaToZoom(initialRegion.longitudeDelta) : DEFAULT_ZOOM;

  const [camera, setCamera] = useState({ center: initialCenter, zoom: initialZoom });
  const lastRegionRef = useRef<Region | null>(null);
  // Tracks programmatic camera moves so we can suppress the region-change
  // callback that fires while the camera animates to a marker. Without this,
  // onRegionChangeComplete writes back into `region` state and creates a
  // feedback loop that yanks the map away from the selected marker.
  const programmaticMoveRef = useRef(false);

  useEffect(() => {
    if (region && !regionsEqual(region, lastRegionRef.current)) {
      lastRegionRef.current = region;
      programmaticMoveRef.current = true;
      setCamera({
        center: [region.longitude, region.latitude],
        zoom: deltaToZoom(region.longitudeDelta),
      });
    }
  }, [region]);

  if (!mapReady) {
    return <View style={[style, { backgroundColor: '#e2e8f0' }]} />;
  }

  const { Camera, LocationPuck, MapView: RNMapboxMapView } = getMapbox();

  return (
    <RNMapboxMapView
      style={style}
      styleURL={getMapboxStyleUrl() ?? 'mapbox://styles/mapbox/streets-v12'}
      onMapIdle={
        onRegionChangeComplete
          ? (state) => {
              // Ignore the region change that results from our own camera
              // animation; only forward user-initiated pans/zooms.
              if (programmaticMoveRef.current) {
                programmaticMoveRef.current = false;
                return;
              }
              const [longitude, latitude] = state.properties.center;
              const zoom = state.properties.zoom ?? DEFAULT_ZOOM;
              const longitudeDelta = 360 / 2 ** zoom;
              const latitudeDelta = longitudeDelta;
              const next: Region = {
                latitude,
                longitude,
                latitudeDelta,
                longitudeDelta,
              };
              // Update lastRegionRef so the useEffect above doesn't
              // re-trigger a programmatic move for this user-initiated change.
              lastRegionRef.current = next;
              onRegionChangeComplete(next);
            }
          : undefined
      }
    >
      <Camera
        centerCoordinate={camera.center}
        zoomLevel={camera.zoom}
        animationMode="flyTo"
        animationDuration={300}
        defaultSettings={{
          centerCoordinate: initialCenter,
          zoomLevel: initialZoom,
        }}
      />
      {showsUserLocation ? <LocationPuck /> : null}
      {children}
    </RNMapboxMapView>
  );
}
