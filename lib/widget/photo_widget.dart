import 'package:flutter/material.dart';
import 'package:jsonplaceholder/model/photos.dart';

class PhotoWidget extends StatelessWidget {
  final Photos photos;

  const PhotoWidget({super.key, required this.photos});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
        side: BorderSide(color: scheme.onSurface, width: 1.5),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: Image.network(
            photos.thumbnailUrl,
            fit: BoxFit.cover,
            width: 64,
            height: 64,
            errorBuilder: (context, error, stackTrace) =>
                _imagePlaceholder(scheme),
          ),
        ),
        title: Text(
          photos.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text('PHOTO #${photos.id}  /  ALBUM #${photos.albumId}'),
        ),
        trailing: Icon(Icons.open_in_new, color: scheme.primary, size: 20),
        onTap: () => _showPhoto(context),
      ),
    );
  }

  void _showPhoto(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          photos.title,
          style: const TextStyle(fontWeight: FontWeight.w900),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(3),
                child: Image.network(
                  photos.url,
                  fit: BoxFit.contain,
                  width: double.infinity,
                  height: 240,
                  errorBuilder: (context, error, stackTrace) =>
                      _imagePlaceholder(scheme, height: 240),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'PHOTO #${photos.id}  /  ALBUM #${photos.albumId}',
                style: TextStyle(
                  color: scheme.secondary,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('TUTUP'),
          ),
        ],
      ),
    );
  }

  Widget _imagePlaceholder(ColorScheme scheme, {double height = 64}) {
    return Container(
      width: double.infinity,
      height: height,
      color: scheme.secondaryContainer,
      alignment: Alignment.center,
      child: Icon(Icons.broken_image_outlined, color: scheme.secondary),
    );
  }
}
