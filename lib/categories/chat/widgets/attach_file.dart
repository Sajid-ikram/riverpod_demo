import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

import 'package:provider/provider.dart';

import '../provider/file_picker_provider.dart';

enum AttachmentOption { photos, camera, document }

Future<void> showAttachmentMenu({
  required BuildContext context,
  required Offset position,
}) async {
  final screenSize = MediaQuery.of(context).size;

  Future<bool> checkAndRequestPermission(Permission permission) async {
    var status = await permission.status;
    if (status.isGranted) {
      return true;
    } else if (status.isDenied || status.isRestricted) {

      await Future.delayed(const Duration(milliseconds: 300));
      status = await permission.request();

      return status.isGranted;
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
      return false;
    }

    return false;
  }

  final selected = await showMenu<AttachmentOption>(
    context: context,
    position: RelativeRect.fromLTRB(
      position.dx - 20,
      position.dy - position.dx * 3.9,
      screenSize.width - position.dx,
      position.dx,
    ),
    color: const Color(0xFF1E1E1E),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    items: [
      PopupMenuItem(
        value: AttachmentOption.photos,
        child: _buildMenuItem(CupertinoIcons.photo, 'Photos'),
      ),
      PopupMenuItem(
        value: AttachmentOption.camera,
        child: _buildMenuItem(CupertinoIcons.photo_camera, 'Camera'),
      ),
      PopupMenuItem(
        value: AttachmentOption.document,
        child: _buildMenuItem(CupertinoIcons.doc, 'Document'),
      ),
    ],
  );

  if (selected != null) {
    switch (selected) {
      case AttachmentOption.photos:
        final granted = await checkAndRequestPermission(Permission.photos);
        if (granted) {
          await FilePicker.platform.pickFiles(type: FileType.image);
          print("File picked +++++++++++++++++ ");
        } else {
          _showPermissionDenied(context);
        }
        break;

      case AttachmentOption.camera:
        final granted = await checkAndRequestPermission(Permission.camera);
        if (granted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Camera tapped")),
          );
        } else {
          _showPermissionDenied(context);
        }
        break;

      case AttachmentOption.document:
        final granted = await checkAndRequestPermission(Permission.mediaLibrary);
        if (granted) {
          var file =  await FilePicker.platform.pickFiles(type: FileType.any);
          if (file != null) {
            final filePath = file.files.single.path;
            if (filePath != null) {
              var provider = Provider.of<FilePickerProvider>(context, listen: false);
              print("File picked +++++++++++++++++ $filePath");
              print("File picked +++++++++++++++++ ${file.files.single.name}");
              print("File picked +++++++++++++++++ ${file.files.single.extension}");
              //provider.changeFileSelectionState(value: true, name: file.files.single.name, type: file.files.single.extension);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("No file selected")),
              );
            }
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("File selection cancelled")),
            );
          }
        } else {
          _showPermissionDenied(context);
        }
        break;
    }
  }
}

Widget _buildMenuItem(IconData icon, String label) {
  return ListTile(
    leading: Icon(icon, color: Colors.white),
    title: Text(label, style: const TextStyle(color: Colors.white)),
    contentPadding: EdgeInsets.zero,
  );
}

void _showPermissionDenied(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('Permission denied. Please enable it in settings.')),
  );
}
