// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_pinpoint_adm_channel_adm_channel_args_doc}
/// The set of arguments for AdmChannel.
/// {@endtemplate}
/// {@macro pulumi_pinpoint_adm_channel_adm_channel_args_doc}
class const AdmChannelArgs({
  /// Application ID.
  required final pulumi.Input<String> applicationId,

  /// Client ID (part of OAuth Credentials) obtained via Amazon Developer Account.
  required final pulumi.Input<String> clientId,

  /// Client Secret (part of OAuth Credentials) obtained via Amazon Developer Account.
  required final pulumi.Input<String> clientSecret,

  /// Whether to enable the channel. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'clientId': clientId,
      'clientSecret': clientSecret,
      'enabled': ?enabled,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
