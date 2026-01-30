import 'package:flutter/material.dart';
import '../models/calc_3d_model.dart';
import '../services/calc_3d_service.dart';
import '../shared/boxes_cache.dart';
import '../utils/web_storage.dart';
import 'dart:convert';


class CalcResultPage extends StatefulWidget {
  final int vehicleId;
  final List<Map<String, dynamic>> boxes;
  

  const CalcResultPage({super.key,
    required this.vehicleId,
    required this.boxes,
      });

  @override
  State<CalcResultPage> createState() => _CalcResultPageState();
}

class _CalcResultPageState extends State<CalcResultPage> {
  late Future<Calc3DResult> future;
  late List<Map<String, dynamic>> boxesState;


  @override
  void initState() {
    super.initState();
    print("✅ Calculated at: ${DateTime.now()}");
     boxesState = List<Map<String, dynamic>>.from(widget.boxes);

    future = Calc3DService.calculate3D( 
      vehicleId: widget.vehicleId,
    boxes: boxesState,);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("3D Calculation Result"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => setState(() {
              future = Calc3DService.calculate3D(  vehicleId: widget.vehicleId,
    boxes: boxesState,);
            }),
          )
        ],
      ),
      body: FutureBuilder<Calc3DResult>(
        future: future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: Text(
                  "Error: ${snapshot.error}",
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            );
          }

          final result = snapshot.data!;
          final success = result.allBoxesFit;

          boxesJsonCache = jsonEncode(
  result.boxFitDetails.expand((b) {
    final parts = b.dimensions.split("×");

    final length = double.tryParse(parts[0].trim()) ?? 10;
    final breadth = double.tryParse(parts[1].trim()) ?? 10;
    final height = double.tryParse(parts[2].replaceAll("m","").trim()) ?? 10;

    final weight = double.tryParse(b.weightPerBox.replaceAll(" kg","")) ?? 10;

    return List.generate(b.fittedQuantity, (_) => {
      "length": length,
      "breadth": breadth,
      "height": height,
      "maxWeight": weight,
      "boxType": b.boxType,
    });
  }).toList(),
);


          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
             _StatusCard(
  success: result.allBoxesFit,
  message: result.message,
),


              const SizedBox(height: 12),

              _SummaryGrid(result: result),
              const SizedBox(height: 18),

              Text(
                "Box Fit Details (${result.boxFitDetails.length})",
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              ...result.boxFitDetails.map((b) => _BoxFitCard(detail: b)),
              const SizedBox(height: 24),

              // ✅ keep this placeholder for later 3D work
            ElevatedButton.icon(
  icon: const Icon(Icons.view_in_ar),
  label: const Text("View 3D Container"),
  onPressed: () {

    final boxesForReact = result.boxFitDetails.expand((b) {
  final parts = b.dimensions.split("×");

  final length = double.parse(parts[0].trim());
  final breadth = double.parse(parts[1].trim());
  final height =
      double.parse(parts[2].replaceAll("m", "").trim());

  final weight =
      double.parse(b.weightPerBox.replaceAll("kg", "").trim());

  // repeat per fittedQuantity
  return List.generate(b.fittedQuantity, (_) => {
        "id": b.boxId,
        "boxType": b.boxType,
        "length": length,
        "breadth": breadth,
        "height": height,
        "maxWeight": weight,
      });
}).toList();


    final json = jsonEncode(boxesForReact);

    boxesJsonCache = json;
    saveBoxesToStorage(json);

    Navigator.pushNamed(context, "/react3d");
  },
),

            ],
          );
        },
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  final bool success;
  final String message;
  const _StatusCard({required this.success, required this.message});

  @override
  Widget build(BuildContext context) {
    final color = success ? Colors.green : Colors.red;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Row(
        children: [
          Icon(success ? Icons.check_circle : Icons.error, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message.isNotEmpty ? message : (success ? "Success" : "Failed"),
              style: TextStyle(fontWeight: FontWeight.bold, color: color),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryGrid extends StatelessWidget {
  final Calc3DResult result;
  const _SummaryGrid({required this.result});

  Widget _tile(BuildContext context, String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white.withOpacity(0.06),
        border: Border.all(color: Colors.white.withOpacity(0.12)),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.indigo.withOpacity(0.16),
            ),
            child: Icon(icon, size: 18, color: Colors.indigo),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10.5,
                    color: Colors.grey,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      // ✅ Smaller tiles
      childAspectRatio: 3.8,
     children: [
  _tile(context, "Total Boxes Fit", result.totalBoxesFit.toString(), Icons.inventory_2),
  _tile(context, "Vehicle Dimensions", result.vehicleDimensions, Icons.local_shipping),

  _tile(
    context,
    "Status",
    result.allBoxesFit ? "All Fit" : "Overflow",
    result.allBoxesFit ? Icons.check_circle : Icons.warning,
  ),

  _tile(context, "Remaining Weight", result.remainingWeight, Icons.scale),
],

    );
  }
}


class _BoxFitCard extends StatelessWidget {
  final BoxFitDetail detail;
  const _BoxFitCard({required this.detail});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              detail.boxType,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 6),
            Text("Dimensions: ${detail.dimensions}"),
            Row(
  children: [
    Text("Requested: ${detail.requestedQuantity}"),
    const SizedBox(width: 10),
    Text(
      "Fitted: ${detail.fittedQuantity}",
      style: TextStyle(
        color: detail.fittedQuantity < detail.requestedQuantity
            ? Colors.redAccent
            : Colors.green,
        fontWeight: FontWeight.bold,
      ),
    ),
  ],
),

            Text("Max/Layer: ${detail.maxBoxesPerLayer} | Layers Used: ${detail.actualLayersUsed}"),
            const SizedBox(height: 6),
            Text("Weight/Box: ${detail.weightPerBox} | Total Weight: ${detail.totalWeightUsed}"),
            Text("Total Volume Used: ${detail.totalVolumeUsed}"),
            const SizedBox(height: 8),
            Text(
              detail.arrangement,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
