import 'package:material_ui/material_ui.dart';

class DetailSection extends StatelessWidget {
  final String title;
  final String value;

  const DetailSection({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 6),
        SelectableText(value.isEmpty ? 'Not provided' : value),
      ],
    );
  }
}
