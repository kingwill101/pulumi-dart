// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Volumes mounted within the app container. Only applicable in the App Engine flexible environment.
class const VolumeResponseAppengineV1beta({
  /// Unique name for the volume.
  required final pulumi.Input<String> name,

  /// Volume size in gigabytes.
  required final pulumi.Input<double> sizeGb,

  /// Underlying volume type, e.g. 'tmpfs'.
  required final pulumi.Input<String> volumeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'sizeGb': sizeGb,
      'volumeType': volumeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sizeGb: pulumi.decodeInput(map['sizeGb'], pulumi.decodeNumber),
      volumeType: pulumi.decodeInput(map['volumeType'], pulumi.decodeString),
    );
  }
}
