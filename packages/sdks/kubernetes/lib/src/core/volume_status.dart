// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_volume_status.dart';

/// VolumeStatus represents the status of a mounted volume. At most one of its members must be specified.
class const VolumeStatus({
  /// image represents an OCI object (a container image or artifact) pulled and mounted on the kubelet's host machine.
  final pulumi.Input<ImageVolumeStatus?>? image,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            ImageVolumeStatus,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        ImageVolumeStatus.fromMap,
      ),
    );
  }
}
