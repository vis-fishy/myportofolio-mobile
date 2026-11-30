import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/certification.dart';
import 'package:myportofolio_mobile/widgets/detail_asset.dart';

class CertificationDetailScreen extends StatelessWidget{
  final Certification cert;

  const CertificationDetailScreen({super.key, required this.cert});

  @override
  Widget build(BuildContext context) {
    final imageUrl = cert.thumbnail.trim();

    return Scaffold(
      appBar: AppBar(
        title: Text(cert.courseName),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (imageUrl.isNotEmpty) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                imageUrl,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 180,
                  alignment: Alignment.center,
                  color: Colors.black12,
                  child: const Icon(Icons.broken_image_outlined, size: 48),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
          const SizedBox(height: 20),
          DetailSection(title: 'Publisher', value: cert.publisher),
          const SizedBox(height: 16),
          DetailSection(title: 'Published in', value: cert.yearDisplay),
          const SizedBox(height: 16),
          DetailSection(title: 'Verification', value: cert.verificationURL),
        ],
      ),
    );
  }
  
}