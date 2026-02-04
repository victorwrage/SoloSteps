import 'package:flutter/material.dart';
import 'package:amap_flutter_map/amap_flutter_map.dart';
import 'package:amap_flutter_base/amap_flutter_base.dart';
import '../../core/config/env_manager.dart';
import '../../services/storage_service.dart';
import '../../models/spot.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final StorageService _storageService = StorageService();
  final Map<String, Marker> _markers = {};

  static const AMapPrivacyStatement amapPrivacyStatement = AMapPrivacyStatement(hasContains: true, hasShow: true, hasAgree: true);

  @override
  void initState() {
    super.initState();
    _loadSpots();
  }

  Future<void> _loadSpots() async {
    final spots = await _storageService.getAllSpots();
    setState(() {
      _markers.clear();
      for (final spot in spots) {
        final marker = Marker(
          position: LatLng(spot.lat, spot.lng),
          infoWindow: InfoWindow(title: spot.name, snippet: '${spot.type} - 评分: ${spot.soloFriendlyScore}'),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            spot.type == '一人食' ? BitmapDescriptor.hueOrange : BitmapDescriptor.hueCyan
          ),
        );
        _markers[spot.id.toString()] = marker;
      }
    });
  }

  void _onMapTap(LatLng latLng) {
    _showAddSpotDialog(latLng);
  }

  void _showAddSpotDialog(LatLng latLng) {
    final nameController = TextEditingController();
    String type = '一人食';
    int score = 5;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('新增宝藏点'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: '名称')),
            DropdownButtonFormField<String>(
              initialValue: type,
              items: ['一人食', '宝藏点'].map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
              onChanged: (v) => type = v!,
              decoration: const InputDecoration(labelText: '类型'),
            ),
            DropdownButtonFormField<int>(
              initialValue: score,
              items: [1, 2, 3, 4, 5].map((s) => DropdownMenuItem(value: s, child: Text(s.toString()))).toList(),
              onChanged: (v) => score = v!,
              decoration: const InputDecoration(labelText: 'i人友好度'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('取消')),
          TextButton(
            onPressed: () async {
              final spot = Spot()
                ..name = nameController.text
                ..lat = latLng.latitude
                ..lng = latLng.longitude
                ..type = type
                ..soloFriendlyScore = score;
              await _storageService.addSpot(spot);
              if (!context.mounted) return;
              Navigator.pop(context);
              _loadSpots();
            },
            child: const Text('保存'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AMapWidget(
        privacyStatement: amapPrivacyStatement,
        apiKey: AMapApiKey(
          androidKey: EnvManager.amapKey,
          iosKey: EnvManager.amapKey,
        ),
        markers: Set<Marker>.of(_markers.values),
        onTap: _onMapTap,
        myLocationStyleOptions: MyLocationStyleOptions(true),
      ),
    );
  }
}
