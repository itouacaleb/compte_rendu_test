import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/status_controller.dart';
import '../data/models/announcement.dart';

class StatusView extends GetView<StatusController> {
  const StatusView({super.key});

  @override
  Widget build(BuildContext context) {
    final items = const [
      (ShipmentStatus.toPrepare, 'À préparer'),
      (ShipmentStatus.inTransit, 'En transit'),
      (ShipmentStatus.delivered, 'Livré'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Changement de statut')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          const SizedBox(height: 16),
          Obx(() => AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                transitionBuilder: (child, anim) =>
                    ScaleTransition(scale: anim, child: child),
                child: Chip(
                  key: ValueKey(controller.status.value),
                  label: Text(
                    items.firstWhere((e) => e.$1 == controller.status.value).$2,
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  backgroundColor: switch (controller.status.value) {
                    ShipmentStatus.toPrepare => Colors.orange,
                    ShipmentStatus.inTransit =>
                      Theme.of(context).colorScheme.primary,
                    ShipmentStatus.delivered => Colors.green,
                  },
                ),
              )),
          const SizedBox(height: 16),
          ...items.map((it) => RadioListTile<ShipmentStatus>(
                title: Text(it.$2),
                value: it.$1,
                groupValue: controller.status.value,
                onChanged: (v) => controller.status.value = v!,
              )),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Get.back(),
              style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: const StadiumBorder()),
              child: const Text('Valider'),
            ),
          ),
        ]),
      ),
    );
  }
}
