// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_gateway_probe_match.dart';

class const GetApplicationGatewayProbe({
  /// The Hostname used for this Probe.
  required final pulumi.Input<String> host,

  /// The ID of the Rewrite Rule Set
  required final pulumi.Input<String> id,

  /// The Interval between two consecutive probes in seconds.
  required final pulumi.Input<int> interval,

  /// A `match` block as defined above.
  required final pulumi.Input<List<GetApplicationGatewayProbeMatch>> matches,

  /// The minimum number of servers that are always marked as healthy.
  required final pulumi.Input<int> minimumServers,

  /// The name of this Application Gateway.
  required final pulumi.Input<String> name,

  /// The URL path to rewrite.
  required final pulumi.Input<String> path,

  /// Whether the host header is picked from the backend HTTP settings.
  required final pulumi.Input<bool> pickHostNameFromBackendHttpSettings,

  /// Custom port which is used for probing the backend servers.
  required final pulumi.Input<int> port,

  /// The Protocol used for this Probe.
  required final pulumi.Input<String> protocol,

  /// Whether the proxy protocol header is enabled for this Probe.
  required final pulumi.Input<bool> proxyProtocolHeaderEnabled,

  /// The Timeout used for this Probe, indicating when a probe becomes unhealthy.
  required final pulumi.Input<int> timeout,

  /// The Unhealthy Threshold for this Probe, which indicates the amount of retries which will be attempted before a node is deemed unhealthy.
  required final pulumi.Input<int> unhealthyThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': host,
      'id': id,
      'interval': interval,
      'matches':
          pulumi.Input.mapInputValue<
            List<GetApplicationGatewayProbeMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationGatewayProbeMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'minimumServers': minimumServers,
      'name': name,
      'path': path,
      'pickHostNameFromBackendHttpSettings':
          pickHostNameFromBackendHttpSettings,
      'port': port,
      'protocol': protocol,
      'proxyProtocolHeaderEnabled': proxyProtocolHeaderEnabled,
      'timeout': timeout,
      'unhealthyThreshold': unhealthyThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
      matches: pulumi.decodeInput(
        map['matches'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayProbeMatch.fromMap,
        ),
      ),
      minimumServers: pulumi.decodeInput(
        map['minimumServers'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      pickHostNameFromBackendHttpSettings: pulumi.decodeInput(
        map['pickHostNameFromBackendHttpSettings'],
        pulumi.decodeBool,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      proxyProtocolHeaderEnabled: pulumi.decodeInput(
        map['proxyProtocolHeaderEnabled'],
        pulumi.decodeBool,
      ),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeInt),
      unhealthyThreshold: pulumi.decodeInput(
        map['unhealthyThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
