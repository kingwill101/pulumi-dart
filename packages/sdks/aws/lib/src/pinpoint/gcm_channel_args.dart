// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_pinpoint_gcm_channel_gcm_channel_args_doc}
/// The set of arguments for GcmChannel.
/// {@endtemplate}
/// {@macro pulumi_pinpoint_gcm_channel_gcm_channel_args_doc}
class const GcmChannelArgs({
  /// Platform credential API key from Google. Conflicts with `serviceJson`.
  final pulumi.Input<String?>? apiKey,

  /// Application ID.
  required final pulumi.Input<String> applicationId,

  /// Default authentication method used for GCM. Valid values: `KEY`, `TOKEN`. Defaults to `KEY`.
  final pulumi.Input<String?>? defaultAuthenticationMethod,

  /// Whether the channel is enabled or disabled. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Service Account JSON from Google to use with the GCM API. Conflicts with `apiKey`.
  final pulumi.Input<String?>? serviceJson,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'applicationId': applicationId,
      'defaultAuthenticationMethod': ?defaultAuthenticationMethod,
      'enabled': ?enabled,
      'region': ?region,
      'serviceJson': ?serviceJson,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalInput(map['apiKey'], pulumi.decodeString),
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      defaultAuthenticationMethod: pulumi.decodeOptionalInput(
        map['defaultAuthenticationMethod'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceJson: pulumi.decodeOptionalInput(
        map['serviceJson'],
        pulumi.decodeString,
      ),
    );
  }
}
