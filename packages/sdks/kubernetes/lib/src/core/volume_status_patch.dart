// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_volume_status_patch.dart';

/// VolumeStatus represents the status of a mounted volume. At most one of its members must be specified.
class const VolumeStatusPatch({
  /// image represents an OCI object (a container image or artifact) pulled and mounted on the kubelet's host machine.
  final pulumi.Input<ImageVolumeStatusPatch?>? image,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            ImageVolumeStatusPatch,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        ImageVolumeStatusPatch.fromMap,
      ),
    );
  }
}
