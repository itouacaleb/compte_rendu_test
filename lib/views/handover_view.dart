import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/handover_controller.dart';
import '../controllers/qr_controller.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../app_routes.dart';

class HandoverView extends StatelessWidget {
  const HandoverView({super.key});

  @override
  Widget build(BuildContext context) {
    final handover = Get.put(HandoverController());
    final qr = Get.put(QrController());

    return Scaffold(
      appBar: AppBar(title: const Text('Remise du colis')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Obx(() {
            final f = handover.pickedFile.value;
            return InkWell(
              onTap: handover.takePhoto,
              child: Container(
                height: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Center(
                  child: f == null
                      ? const Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.photo_camera, size: 36),
                            SizedBox(height: 8),
                            Text('Prendre une photo')
                          ],
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.file(f,
                              fit: BoxFit.cover, width: double.infinity),
                        ),
                ),
              ),
            );
          }),
          const SizedBox(height: 16),
          const Text('Confirmer par QR ou PIN'),
          const SizedBox(height: 8),
          Obx(() => QrImageView(data: qr.payload.value, size: 140)),
          const SizedBox(height: 8),
          Obx(() => SelectableText(qr.pin.value,
              style: const TextStyle(fontSize: 22, letterSpacing: 6))),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Get.offAllNamed(AppRoutes.confirmation),
              style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: const StadiumBorder()),
              child: const Text('Valider la remise'),
            ),
          ),
        ]),
      ),
    );
  }
}
