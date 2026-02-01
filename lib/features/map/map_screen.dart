import 'package:flutter/material.dart';
import 'package:amap_flutter_map/amap_flutter_map.dart';
import 'package:amap_flutter_base/amap_flutter_base.dart';
import 'package:solo_steps/core/config/env_manager.dart';
import 'package:solo_steps/models/spot.dart';
import 'package:solo_steps/services/storage_service.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final StorageService _storageService = StorageService();
  List<Spot> _spots = [];
  Map<String, Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _loadSpots();
  }

  Future<void> _loadSpots() async {
    final spots = await _storageService.getAllSpots();
    setState(() {
      _spots = spots;
      _markers = {
        for (var spot in _spots)
          spot.id.toString(): Marker(
            position: LatLng(spot.lat, spot.lng),
            infoWindow: InfoWindow(title: spot.name, snippet: spot.comment),
          )
      };
    });
  }

  void _onMapTap(LatLng latLng) {
    _showAddSpotDialog(latLng);
  }

  void _showAddSpotDialog(LatLng latLng) {
    final nameController = TextEditingController();
    final commentController = TextEditingController();
    String selectedType = '一人食';
    int score = 5;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('新增宝藏点'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: '名称'),
                ),
                DropdownButton<String>(
                  value: selectedType,
                  items: ['一人食', '宝藏点']
                      .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                      .toList(),
                  onChanged: (v) => setDialogState(() => selectedType = v!),
                ),
                const Text('i人友好评分'),
                Slider(
                  value: score.toDouble(),
                  min: 1,
                  max: 5,
                  divisions: 4,
                  label: score.toString(),
                  onChanged: (v) => setDialogState(() => score = v.toInt()),
                ),
                TextField(
                  controller: commentController,
                  decoration: const InputDecoration(labelText: '评价'),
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
                final spot = Spot()
                  ..name = nameController.text
                  ..lat = latLng.latitude
                  ..lng = latLng.longitude
                  ..type = selectedType
                  ..soloFriendlyScore = score
                  ..comment = commentController.text;
                await _storageService.addSpot(spot);
                _loadSpots();
                if (!context.mounted) return;
                Navigator.pop(context);
              },
              child: const Text('保存'),
            ),
          ],
        ),
      ),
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
        markers: Set<Marker>.of(_markers.values),
        onTap: _onMapTap,
        myLocationStyleOptions: MyLocationStyleOptions(true),
      ),
    );
  }
}
