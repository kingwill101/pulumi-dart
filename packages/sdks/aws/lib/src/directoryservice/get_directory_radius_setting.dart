// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDirectoryRadiusSetting({
  /// The protocol specified for your RADIUS endpoints.
  required final pulumi.Input<String> authenticationProtocol,

  /// Display label.
  required final pulumi.Input<String> displayLabel,

  /// Port that your RADIUS server is using for communications.
  required final pulumi.Input<int> radiusPort,

  /// Maximum number of times that communication with the RADIUS server is attempted.
  required final pulumi.Input<int> radiusRetries,

  /// Set of strings that contains the fully qualified domain name (FQDN) or IP addresses of the RADIUS server endpoints, or the FQDN or IP addresses of your RADIUS server load balancer.
  required final pulumi.Input<List<String>> radiusServers,

  /// Amount of time, in seconds, to wait for the RADIUS server to respond.
  required final pulumi.Input<int> radiusTimeout,

  /// Not currently used.
  required final pulumi.Input<bool> useSameUsername,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationProtocol': authenticationProtocol,
      'displayLabel': displayLabel,
      'radiusPort': radiusPort,
      'radiusRetries': radiusRetries,
      'radiusServers': radiusServers,
      'radiusTimeout': radiusTimeout,
      'useSameUsername': useSameUsername,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationProtocol: pulumi.decodeInput(
        map['authenticationProtocol'],
        pulumi.decodeString,
      ),
      displayLabel: pulumi.decodeInput(
        map['displayLabel'],
        pulumi.decodeString,
      ),
      radiusPort: pulumi.decodeInput(map['radiusPort'], pulumi.decodeInt),
      radiusRetries: pulumi.decodeInput(map['radiusRetries'], pulumi.decodeInt),
      radiusServers: pulumi.decodeInput(
        map['radiusServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      radiusTimeout: pulumi.decodeInput(map['radiusTimeout'], pulumi.decodeInt),
      useSameUsername: pulumi.decodeInput(
        map['useSameUsername'],
        pulumi.decodeBool,
      ),
    );
  }
}
