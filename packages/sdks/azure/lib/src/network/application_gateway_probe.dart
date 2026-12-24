// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_probe_match.dart';

class const ApplicationGatewayProbe({
  /// The hostname used for this Probe. If the Application Gateway is configured for a single site, by default the hostname should be specified as `127.0.0.1`, unless otherwise configured in custom Probe.
  ///
  /// &gt; **Note:** Exactly one of `host` or `pickHostNameFromBackendHttpSettings` must be set when `protocol` is `Http` or `Https`. Neither can be set when `protocol` is `Tcp` or `Tls`.
  final pulumi.Input<String?>? host,

  /// The ID of the Rewrite Rule Set
  final pulumi.Input<String?>? id,

  /// The interval between two consecutive probes in seconds. Possible values range from `1` to `86400`.
  required final pulumi.Input<int> interval,

  /// A `match` block as defined above.
  ///
  /// &gt; **Note:** `match` cannot be set when `protocol` is set to `Tcp` or `Tls`.
  final pulumi.Input<ApplicationGatewayProbeMatch?>? match,

  /// The minimum number of servers that are always marked as healthy. Defaults to `0`.
  final pulumi.Input<int?>? minimumServers,

  /// The name of the Probe.
  required final pulumi.Input<String> name,

  /// The relative URL path of the Probe. Valid value starts with `/`.
  ///
  /// &gt; **Note:** `path` cannot be set when `protocol` is set to `Tcp` or `Tls`. `path` must be specified when `protocol` is `Http` or `Https`.
  final pulumi.Input<String?>? path,

  /// Whether the host header should be picked from the backend HTTP settings. Defaults to `false`.
  ///
  /// &gt; **Note:** `pickHostNameFromBackendHttpSettings` cannot be set when `protocol` is set to `Tcp` or `Tls`.
  final pulumi.Input<bool?>? pickHostNameFromBackendHttpSettings,

  /// Custom port which will be used for probing the backend servers. Possible values range from `1` to `65535`.
  ///
  /// &gt; **Note:** In case `port` is not set, the port from the backend settings will be used. This property is valid for `Basic`, `Standard_v2`, and `WAF_v2` SKUs only.
  final pulumi.Input<int?>? port,

  /// The protocol used for this Probe. Possible values are `Http`, `Https`, `Tcp`, and `Tls`.
  required final pulumi.Input<String> protocol,

  /// Whether the proxy protocol header is enabled for this Probe. Defaults to `false`.
  ///
  /// &gt; **Note:** `proxyProtocolHeaderEnabled` can only be set when `protocol` is `Tcp` or `Tls`.
  final pulumi.Input<bool?>? proxyProtocolHeaderEnabled,

  /// The timeout in seconds used for this Probe, which indicates when a Probe becomes unhealthy. Possible values range from `1` to `86400`.
  ///
  /// &gt; **Note:** The `timeout` value should not be greater than the `interval` value.
  required final pulumi.Input<int> timeout,

  /// The unhealthy threshold for this Probe, which indicates the amount of retries which should be attempted before a node is deemed unhealthy. Possible values range from `1` to `20`.
  required final pulumi.Input<int> unhealthyThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': ?host,
      'id': ?id,
      'interval': interval,
      'match':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayProbeMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
      'minimumServers': ?minimumServers,
      'name': name,
      'path': ?path,
      'pickHostNameFromBackendHttpSettings':
          ?pickHostNameFromBackendHttpSettings,
      'port': ?port,
      'protocol': protocol,
      'proxyProtocolHeaderEnabled': ?proxyProtocolHeaderEnabled,
      'timeout': timeout,
      'unhealthyThreshold': unhealthyThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
      match: pulumi.decodeOptionalObjectInput(
        map['match'],
        ApplicationGatewayProbeMatch.fromMap,
      ),
      minimumServers: pulumi.decodeOptionalInput(
        map['minimumServers'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      pickHostNameFromBackendHttpSettings: pulumi.decodeOptionalInput(
        map['pickHostNameFromBackendHttpSettings'],
        pulumi.decodeBool,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      proxyProtocolHeaderEnabled: pulumi.decodeOptionalInput(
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
