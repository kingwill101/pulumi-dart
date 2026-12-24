// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_probe_health_response_match_response.dart';

/// Probe of the application gateway.
class const ApplicationGatewayProbeResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Host name to send the probe to.
  final pulumi.Input<String?>? host,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The probing interval in seconds. This is the time interval between two consecutive probes. Acceptable values are from 1 second to 86400 seconds.
  final pulumi.Input<int?>? interval,

  /// Criterion for classifying a healthy probe response.
  final pulumi.Input<ApplicationGatewayProbeHealthResponseMatchResponse?>?
  match,

  /// Minimum number of servers that are always marked healthy. Default value is 0.
  final pulumi.Input<int?>? minServers,

  /// Name of the probe that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Relative path of probe. Valid path starts from '/'. Probe is sent to &lt;Protocol&gt;://&lt;host&gt;:&lt;port&gt;&lt;path&gt;.
  final pulumi.Input<String?>? path,

  /// Whether the host header should be picked from the backend http settings. Default value is false.
  final pulumi.Input<bool?>? pickHostNameFromBackendHttpSettings,

  /// Whether the server name indication should be picked from the backend settings for Tls protocol. Default value is false.
  final pulumi.Input<bool?>? pickHostNameFromBackendSettings,

  /// Custom port which will be used for probing the backend servers. The valid value ranges from 1 to 65535. In case not set, port from http settings will be used. This property is valid for Basic, Standard_v2 and WAF_v2 only.
  final pulumi.Input<int?>? port,

  /// The protocol used for the probe.
  final pulumi.Input<String?>? protocol,

  /// The provisioning state of the probe resource.
  required final pulumi.Input<String> provisioningState,

  /// The probe timeout in seconds. Probe marked as failed if valid response is not received with this timeout period. Acceptable values are from 1 second to 86400 seconds.
  final pulumi.Input<int?>? timeout,

  /// Type of the resource.
  required final pulumi.Input<String> type,

  /// The probe retry count. Backend server is marked down after consecutive probe failure count reaches UnhealthyThreshold. Acceptable values are from 1 second to 20.
  final pulumi.Input<int?>? unhealthyThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'host': ?host,
      'id': ?id,
      'interval': ?interval,
      'match':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayProbeHealthResponseMatchResponse,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
      'minServers': ?minServers,
      'name': ?name,
      'path': ?path,
      'pickHostNameFromBackendHttpSettings':
          ?pickHostNameFromBackendHttpSettings,
      'pickHostNameFromBackendSettings': ?pickHostNameFromBackendSettings,
      'port': ?port,
      'protocol': ?protocol,
      'provisioningState': provisioningState,
      'timeout': ?timeout,
      'type': type,
      'unhealthyThreshold': ?unhealthyThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      match: pulumi.decodeOptionalObjectInput(
        map['match'],
        ApplicationGatewayProbeHealthResponseMatchResponse.fromMap,
      ),
      minServers: pulumi.decodeOptionalInput(
        map['minServers'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      pickHostNameFromBackendHttpSettings: pulumi.decodeOptionalInput(
        map['pickHostNameFromBackendHttpSettings'],
        pulumi.decodeBool,
      ),
      pickHostNameFromBackendSettings: pulumi.decodeOptionalInput(
        map['pickHostNameFromBackendSettings'],
        pulumi.decodeBool,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      unhealthyThreshold: pulumi.decodeOptionalInput(
        map['unhealthyThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
