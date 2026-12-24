// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GPU settings for the Agent Pool.
class const GPUProfileResponse({
  /// Whether to install GPU drivers. When it's not specified, default is Install.
  final pulumi.Input<String?>? driver,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'driver': ?driver};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      driver: pulumi.decodeOptionalInput(map['driver'], pulumi.decodeString),
    );
  }
}
