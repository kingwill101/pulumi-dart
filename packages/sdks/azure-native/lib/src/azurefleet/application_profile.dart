// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmgallery_application.dart';

/// Contains the list of gallery applications that should be made available to the
/// VM/VMSS
class const ApplicationProfile({
  /// Specifies the gallery applications that should be made available to the VM/VMSS
  final pulumi.Input<List<VMGalleryApplication>?>? galleryApplications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'galleryApplications':
          ?pulumi.Input.mapOptionalInputValue<
            List<VMGalleryApplication>,
            List<Map<String, dynamic>>
          >(
            galleryApplications,
            (value) =>
                pulumi.Input.encodeList<
                  VMGalleryApplication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      galleryApplications: pulumi.decodeOptionalInput(
        map['galleryApplications'],
        (value) => pulumi.decodeObjectList(value, VMGalleryApplication.fromMap),
      ),
    );
  }
}
