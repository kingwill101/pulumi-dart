// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_probe_request_type.dart';
import 'probe_protocol.dart';

/// The JSON object that contains the properties to send health probes to origin.
class const HealthProbeParameters({
  /// The number of seconds between health probes.Default is 240sec.
  final pulumi.Input<int?>? probeIntervalInSeconds,

  /// The path relative to the origin that is used to determine the health of the origin.
  final pulumi.Input<String?>? probePath,

  /// Protocol to use for health probe.
  final pulumi.Input<ProbeProtocol?>? probeProtocol,

  /// The type of health probe request that is made.
  final pulumi.Input<HealthProbeRequestType?>? probeRequestType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'probeIntervalInSeconds': ?probeIntervalInSeconds,
      'probePath': ?probePath,
      'probeProtocol':
          ?pulumi.Input.mapOptionalInputValue<ProbeProtocol, String>(
            probeProtocol,
            (value) => value.wireValue,
          ),
      'probeRequestType':
          ?pulumi.Input.mapOptionalInputValue<HealthProbeRequestType, String>(
            probeRequestType,
            (value) => value.wireValue,
          ),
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
      probeProtocol: pulumi.decodeEnumOptionalInput(
        map['probeProtocol'],
        ProbeProtocol.fromValue,
      ),
      probeRequestType: pulumi.decodeEnumOptionalInput(
        map['probeRequestType'],
        HealthProbeRequestType.fromValue,
      ),
    );
  }
}
