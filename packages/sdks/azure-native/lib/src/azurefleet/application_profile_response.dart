// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmgallery_application_response.dart';

/// Contains the list of gallery applications that should be made available to the
/// VM/VMSS
class const ApplicationProfileResponse({
  /// Specifies the gallery applications that should be made available to the VM/VMSS
  final pulumi.Input<List<VMGalleryApplicationResponse>?>? galleryApplications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'galleryApplications':
          ?pulumi.Input.mapOptionalInputValue<
            List<VMGalleryApplicationResponse>,
            List<Map<String, dynamic>>
          >(
            galleryApplications,
            (value) =>
                pulumi.Input.encodeList<
                  VMGalleryApplicationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      galleryApplications: pulumi.decodeOptionalInput(
        map['galleryApplications'],
        (value) => pulumi.decodeObjectList(
          value,
          VMGalleryApplicationResponse.fromMap,
        ),
      ),
    );
  }
}
