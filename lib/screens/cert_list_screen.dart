import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/certification.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:provider/provider.dart';

class CertListScreen extends StatefulWidget {
  const CertListScreen({super.key});

  @override
  State<CertListScreen> createState() => _CertListScreenState();
}

class _CertListScreenState extends State<CertListScreen> {
  late Future<List<Certification>> _certsFuture;

  @override
  void initState() {
    super.initState();
    _certsFuture = context.read<ApiClient>().getCert();
  }

  Future<void> _reload() async {
    final future = context.read<ApiClient>().getCert();
    setState(() {
      _certsFuture = future;
    });
    await future;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Achievements: Certification')),
      drawer: const LeftDrawer(),
      body: FutureBuilder<List<Certification>>(
        future: _certsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Failed to load certification: ${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: _reload,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          // CHECK: When certification is empty, return a centered 'No certification found.' message
          // wrapped in RefreshIndicator + SingleChildScrollView(physics: AlwaysScrollableScrollPhysics())
          // so pull-to-refresh still works on an empty list.
          final certs = snapshot.data ?? const <Certification>[];
          if (certs.isEmpty){
            return RefreshIndicator(
              onRefresh: _reload,
              child: LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: const Center(child: Text('No certifications found.')),
                  ),
                ),
              ),
            );
          }

          // CHECK: Return a RefreshIndicator (onRefresh: _reload) wrapping a
          // ListView.builder that renders a Card/ListTile for each project
          // (showing project.title, project.techStack, and project.description)
          // and navigates to ProjectDetailScreen(project: project) on tap.
          return RefreshIndicator(
            onRefresh: _reload,
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: certs.length,
              itemBuilder: (context, index) {
                final cert = certs[index];
                return Card(
                  child: ListTile(
                    title: Text(cert.courseName),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(cert.publisher),
                        Text(cert.yearDisplay),
                      ],
                    ),
                    // onTap: () => Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (_) => ProjectDetailScreen(project: cert),
                    //   ),
                    // ),
                    // TODO: build cert detail screen
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
