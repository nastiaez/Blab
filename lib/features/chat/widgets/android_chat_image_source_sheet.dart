import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/widgets/blab_icon.dart';
import '../../../shared/widgets/selection/blab_selection_sheet.dart';

Future<ImageSource?> showAndroidChatImageSourceSheet(BuildContext context) =>
    showBlabModalSheet<ImageSource>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: BlabIcon(
                name: 'media-image - 20',
                size: 20,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              title: Text(context.l10n.photos),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
            ListTile(
              leading: BlabIcon(
                name: 'camera - 20',
                size: 20,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              title: Text(context.l10n.camera),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
          ],
        ),
      ),
    );
