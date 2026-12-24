// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_config_response.dart';

/// Describes a Target Proxy that uses this Certificate Map.
class const GclbTargetResponse({
  /// IP configurations for this Target Proxy where the Certificate Map is serving.
  required final pulumi.Input<List<IpConfigResponse>> ipConfigs,

  /// This field returns the resource name in the following format: `//compute.googleapis.com/projects/*/global/targetHttpsProxies/*`.
  required final pulumi.Input<String> targetHttpsProxy,

  /// This field returns the resource name in the following format: `//compute.googleapis.com/projects/*/global/targetSslProxies/*`.
  required final pulumi.Input<String> targetSslProxy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipConfigs':
          pulumi.Input.mapInputValue<
            List<IpConfigResponse>,
            List<Map<String, dynamic>>
          >(
            ipConfigs,
            (value) =>
                pulumi.Input.encodeList<IpConfigResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'targetHttpsProxy': targetHttpsProxy,
      'targetSslProxy': targetSslProxy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipConfigs: pulumi.decodeInput(
        map['ipConfigs'],
        (value) => pulumi.decodeObjectList(value, IpConfigResponse.fromMap),
      ),
      targetHttpsProxy: pulumi.decodeInput(
        map['targetHttpsProxy'],
        pulumi.decodeString,
      ),
      targetSslProxy: pulumi.decodeInput(
        map['targetSslProxy'],
        pulumi.decodeString,
      ),
    );
  }
}
