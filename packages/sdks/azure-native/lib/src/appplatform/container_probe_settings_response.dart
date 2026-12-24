// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Container liveness and readiness probe settings
class const ContainerProbeSettingsResponse({
  /// Indicates whether disable the liveness and readiness probe
  final pulumi.Input<bool?>? disableProbe,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disableProbe': ?disableProbe};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableProbe: pulumi.decodeOptionalInput(
        map['disableProbe'],
        pulumi.decodeBool,
      ),
    );
  }
}
