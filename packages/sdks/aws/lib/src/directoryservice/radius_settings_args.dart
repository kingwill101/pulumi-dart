// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_directoryservice_radius_settings_radius_settings_args_doc}
/// The set of arguments for RadiusSettings.
/// {@endtemplate}
/// {@macro pulumi_directoryservice_radius_settings_radius_settings_args_doc}
class const RadiusSettingsArgs({
  /// The protocol specified for your RADIUS endpoints. Valid values: `PAP`, `CHAP`, `MS-CHAPv1`, `MS-CHAPv2`.
  required final pulumi.Input<String> authenticationProtocol,

  /// The identifier of the directory for which you want to manager RADIUS settings.
  required final pulumi.Input<String> directoryId,

  /// Display label.
  required final pulumi.Input<String> displayLabel,

  /// The port that your RADIUS server is using for communications. Your self-managed network must allow inbound traffic over this port from the AWS Directory Service servers.
  required final pulumi.Input<int> radiusPort,

  /// The maximum number of times that communication with the RADIUS server is attempted. Minimum value of `0`. Maximum value of `10`.
  required final pulumi.Input<int> radiusRetries,

  /// An array of strings that contains the fully qualified domain name (FQDN) or IP addresses of the RADIUS server endpoints, or the FQDN or IP addresses of your RADIUS server load balancer.
  required final pulumi.Input<List<String>> radiusServers,

  /// The amount of time, in seconds, to wait for the RADIUS server to respond. Minimum value of `1`. Maximum value of `50`.
  required final pulumi.Input<int> radiusTimeout,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Required for enabling RADIUS on the directory.
  required final pulumi.Input<String> sharedSecret,

  /// Not currently used.
  final pulumi.Input<bool?>? useSameUsername,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationProtocol': authenticationProtocol,
      'directoryId': directoryId,
      'displayLabel': displayLabel,
      'radiusPort': radiusPort,
      'radiusRetries': radiusRetries,
      'radiusServers': radiusServers,
      'radiusTimeout': radiusTimeout,
      'region': ?region,
      'sharedSecret': sharedSecret,
      'useSameUsername': ?useSameUsername,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationProtocol: pulumi.decodeInput(
        map['authenticationProtocol'],
        pulumi.decodeString,
      ),
      directoryId: pulumi.decodeInput(map['directoryId'], pulumi.decodeString),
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
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sharedSecret: pulumi.decodeInput(
        map['sharedSecret'],
        pulumi.decodeString,
      ),
      useSameUsername: pulumi.decodeOptionalInput(
        map['useSameUsername'],
        pulumi.decodeBool,
      ),
    );
  }
}
