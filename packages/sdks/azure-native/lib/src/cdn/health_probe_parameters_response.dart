// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The JSON object that contains the properties to send health probes to origin.
class const HealthProbeParametersResponse({
  /// The number of seconds between health probes.Default is 240sec.
  final pulumi.Input<int?>? probeIntervalInSeconds,

  /// The path relative to the origin that is used to determine the health of the origin.
  final pulumi.Input<String?>? probePath,

  /// Protocol to use for health probe.
  final pulumi.Input<String?>? probeProtocol,

  /// The type of health probe request that is made.
  final pulumi.Input<String?>? probeRequestType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'probeIntervalInSeconds': ?probeIntervalInSeconds,
      'probePath': ?probePath,
      'probeProtocol': ?probeProtocol,
      'probeRequestType': ?probeRequestType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      probeIntervalInSeconds: pulumi.decodeOptionalInput(
        map['probeIntervalInSeconds'],
        pulumi.decodeInt,
      ),
      probePath: pulumi.decodeOptionalInput(
        map['probePath'],
        pulumi.decodeString,
      ),
      probeProtocol: pulumi.decodeOptionalInput(
        map['probeProtocol'],
        pulumi.decodeString,
      ),
      probeRequestType: pulumi.decodeOptionalInput(
        map['probeRequestType'],
        pulumi.decodeString,
      ),
    );
  }
}
