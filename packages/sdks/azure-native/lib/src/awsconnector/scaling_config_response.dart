// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ScalingConfig
class const ScalingConfigResponse({
  /// Property desiredSize
  final pulumi.Input<int?>? desiredSize,

  /// Property maxSize
  final pulumi.Input<int?>? maxSize,

  /// Property minSize
  final pulumi.Input<int?>? minSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'desiredSize': ?desiredSize,
      'maxSize': ?maxSize,
      'minSize': ?minSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      desiredSize: pulumi.decodeOptionalInput(
        map['desiredSize'],
        pulumi.decodeInt,
      ),
      maxSize: pulumi.decodeOptionalInput(map['maxSize'], pulumi.decodeInt),
      minSize: pulumi.decodeOptionalInput(map['minSize'], pulumi.decodeInt),
    );
  }
}
