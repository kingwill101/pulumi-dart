// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describe a container image
class const ContainerImagePatch({
  /// Names by which this image is known. e.g. ["kubernetes.example/hyperkube:v1.0.7", "cloud-vendor.registry.example/cloud-vendor/hyperkube:v1.0.7"]
  final pulumi.Input<List<String>?>? names,

  /// The size of the image in bytes.
  final pulumi.Input<int?>? sizeBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'names': ?names, 'sizeBytes': ?sizeBytes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      names: pulumi.decodeOptionalInput(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sizeBytes: pulumi.decodeOptionalInput(map['sizeBytes'], pulumi.decodeInt),
    );
  }
}
