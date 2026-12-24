// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Volumes mounted within the app container. Only applicable in the App Engine flexible environment.
class const VolumeAppengineV1beta({
  /// Unique name for the volume.
  final pulumi.Input<String?>? name,

  /// Volume size in gigabytes.
  final pulumi.Input<double?>? sizeGb,

  /// Underlying volume type, e.g. 'tmpfs'.
  final pulumi.Input<String?>? volumeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'sizeGb': ?sizeGb,
      'volumeType': ?volumeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sizeGb: pulumi.decodeOptionalInput(map['sizeGb'], pulumi.decodeNumber),
      volumeType: pulumi.decodeOptionalInput(
        map['volumeType'],
        pulumi.decodeString,
      ),
    );
  }
}
