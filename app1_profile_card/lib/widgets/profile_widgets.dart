import 'package:flutter/material.dart';

/// Coloured banner with the round photo on top.
class PhotoHeader extends StatelessWidget {
  const PhotoHeader({
    super.key,
    required this.initials,
    required this.imagePath,
  });

  final String initials;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        // The padding leaves room for the lower half of the photo.
        Padding(
          padding: const EdgeInsets.only(bottom: 50),
          child: Container(
            height: 90,
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.elliptical(250, 40),
              ),
            ),
          ),
        ),
        CircleAvatar(
          radius: 60,
          backgroundColor: colors.surface,
          child: CircleAvatar(
            radius: 55,
            backgroundColor: colors.primary,
            foregroundImage: AssetImage(imagePath),
            // The initials show if the photo cannot be loaded.
            child: Text(
              initials,
              style: TextStyle(fontSize: 32, color: colors.onPrimary),
            ),
          ),
        ),
      ],
    );
  }
}

/// Name, matric number badge, department and level.
class NameAndDetails extends StatelessWidget {
  const NameAndDetails({
    super.key,
    required this.name,
    required this.matricNumber,
    required this.department,
    required this.level,
  });

  final String name;
  final String matricNumber;
  final String department;
  final String level;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      children: [
        Text(
          name,
          textAlign: TextAlign.center,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: colors.primaryContainer,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            'Matric No: $matricNumber',
            style: TextStyle(
              color: colors.onPrimaryContainer,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _InfoRow(Icons.school_outlined, department),
            const SizedBox(height: 8),
            _InfoRow(Icons.layers_outlined, level),
          ],
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.icon, this.text);

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 12),
        Text(text),
      ],
    );
  }
}

/// Icon and heading for a section.
class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Icon(icon, color: theme.colorScheme.primary),
        const SizedBox(width: 8),
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

/// One bordered contact row.
class ContactTile extends StatelessWidget {
  const ContactTile({super.key, required this.icon, required this.value});

  final IconData icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        dense: true,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: colors.outlineVariant),
          borderRadius: BorderRadius.circular(12),
        ),
        leading: Icon(icon, color: colors.primary),
        title: Text(value),
      ),
    );
  }
}