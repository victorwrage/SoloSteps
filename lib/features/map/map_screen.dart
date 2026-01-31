import 'package:flutter/material.dart';
import 'package:amap_flutter_map/amap_flutter_map.dart';
import 'package:amap_flutter_base/amap_flutter_base.dart';
import 'package:solo_steps/services/storage_service.dart';
import 'package:solo_steps/models/spot.dart';
import 'package:solo_steps/core/config/env_manager.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final Map<String, Marker> _markers = <String, Marker>{};

  @override
  void initState() {
    super.initState();
    _loadSpots();
  }

  Future<void> _loadSpots() async {
    final spots = await StorageService.getAllSpots();
    setState(() {
      _markers.clear();
      for (final spot in spots) {
        final marker = Marker(
          position: LatLng(spot.lat, spot.lng),
          infoWindow: InfoWindow(title: spot.name, snippet: spot.comment),
        );
        _markers[spot.id.toString()] = marker;
      }
    });
  }

  void _onMapTap(LatLng latLng) {
    showDialog(
      context: context,
      builder: (context) {
        String name = '';
        String type = '一人食';
        String comment = '';

        return AlertDialog(
          title: const Text('新增宝藏点'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: const InputDecoration(labelText: '名称'),
                  onChanged: (value) => name = value,
                ),
                DropdownButtonFormField<String>(
                  value: type,
                  items: ['一人食', '宝藏点']
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (value) => type = value!,
                  decoration: const InputDecoration(labelText: '类型'),
                ),
                TextField(
                  decoration: const InputDecoration(labelText: '点评'),
                  onChanged: (value) => comment = value,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('取消'),
            ),
            TextButton(
              onPressed: () async {
                if (name.isEmpty) return;
                final spot = Spot()
                  ..name = name
                  ..lat = latLng.latitude
                  ..lng = latLng.longitude
                  ..type = type
                  ..soloFriendlyScore = 5
                  ..comment = comment;
                await StorageService.addSpot(spot);
                _loadSpots();
                if (mounted) Navigator.pop(context);
              },
              child: const Text('保存'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AMapWidget(
        apiKey: AMapApiKey(
          androidKey: EnvManager.amapKey,
          iosKey: EnvManager.amapKey,
        ),
        myLocationStyleOptions: MyLocationStyleOptions(true),
        markers: Set<Marker>.of(_markers.values),
        onTap: _onMapTap,
      ),
    );
  }
}
