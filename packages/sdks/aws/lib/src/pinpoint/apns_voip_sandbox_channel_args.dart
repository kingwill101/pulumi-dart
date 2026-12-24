// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_pinpoint_apns_voip_sandbox_channel_apns_voip_sandbox_channel_args_doc}
/// The set of arguments for ApnsVoipSandboxChannel.
/// {@endtemplate}
/// {@macro pulumi_pinpoint_apns_voip_sandbox_channel_apns_voip_sandbox_channel_args_doc}
class const ApnsVoipSandboxChannelArgs({
  /// Application ID.
  required final pulumi.Input<String> applicationId,

  /// ID assigned to your iOS app. To find this value, choose Certificates, IDs & Profiles, choose App IDs in the Identifiers section, and choose your app. Required if using Key credentials.
  final pulumi.Input<String?>? bundleId,

  /// Pem encoded TLS Certificate from Apple. Required if using Certificate credentials.
  final pulumi.Input<String?>? certificate,

  /// Default authentication method used for APNs. __NOTE__: AWS End User Messaging uses this default for every APNs push notification that you send using the console. You can override the default when you send a message programmatically using the AWS End User Messaging API, the AWS CLI, or an AWS SDK. If your default authentication type fails, AWS End User Messaging doesn't attempt to use the other authentication type.
  final pulumi.Input<String?>? defaultAuthenticationMethod,

  /// Whether the channel is enabled or disabled. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Certificate Private Key file (ie. `.key` file). Required if using Certificate credentials.
  final pulumi.Input<String?>? privateKey,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID assigned to your Apple developer account team. This value is provided on the Membership page. Required if using Key credentials.
  final pulumi.Input<String?>? teamId,

  /// `.p8` file that you download from your Apple developer account when you create an authentication key. Required if using Key credentials.
  final pulumi.Input<String?>? tokenKey,

  /// ID assigned to your signing key. To find this value, choose Certificates, IDs & Profiles, and choose your key in the Keys section. Required if using Key credentials.
  final pulumi.Input<String?>? tokenKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'bundleId': ?bundleId,
      'certificate': ?certificate,
      'defaultAuthenticationMethod': ?defaultAuthenticationMethod,
      'enabled': ?enabled,
      'privateKey': ?privateKey,
      'region': ?region,
      'teamId': ?teamId,
      'tokenKey': ?tokenKey,
      'tokenKeyId': ?tokenKeyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      bundleId: pulumi.decodeOptionalInput(
        map['bundleId'],
        pulumi.decodeString,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      defaultAuthenticationMethod: pulumi.decodeOptionalInput(
        map['defaultAuthenticationMethod'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      teamId: pulumi.decodeOptionalInput(map['teamId'], pulumi.decodeString),
      tokenKey: pulumi.decodeOptionalInput(
        map['tokenKey'],
        pulumi.decodeString,
      ),
      tokenKeyId: pulumi.decodeOptionalInput(
        map['tokenKeyId'],
        pulumi.decodeString,
      ),
    );
  }
}
