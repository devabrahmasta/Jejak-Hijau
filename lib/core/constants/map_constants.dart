


import 'package:latlong2/latlong.dart';

class MapConstants {
  MapConstants._();



  static const LatLng defaultCenter = LatLng(-0.5, 116.5);
  static const double defaultZoom = 5.5;
  static const double minZoom = 3.0;
  static const double maxZoom = 18.0;



  static const String osmTileUrl =
      'https://tile.openstreetmap.org/{z}/{x}/{y}.png';


  static const String esriSatelliteTileUrl =
      'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}';


  static const String topoTileUrl =
      'https://{s}.tile.opentopomap.org/{z}/{x}/{y}.png';


  static const String osmAttribution = '© OpenStreetMap contributors';
  static const String esriAttribution = '© Esri, DigitalGlobe, GeoEye';


  static const double markerSize = 40.0;
  static const double clusterRadius = 80.0;



  static const double ndviHealthyThreshold = 0.5;   // > 0.5 = Sehat
  static const double ndviDecliningThreshold = 0.2; // 0.2–0.5 = Menurun

}
