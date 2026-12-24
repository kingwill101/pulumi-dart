// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_chime_voice_connector_termination_voice_connector_termination_args_doc}
/// The set of arguments for VoiceConnectorTermination.
/// {@endtemplate}
/// {@macro pulumi_chime_voice_connector_termination_voice_connector_termination_args_doc}
class const VoiceConnectorTerminationArgs({
  /// The countries to which calls are allowed, in ISO 3166-1 alpha-2 format.
  required final pulumi.Input<List<String>> callingRegions,

  /// The IP addresses allowed to make calls, in CIDR format.
  required final pulumi.Input<List<String>> cidrAllowLists,

  /// The limit on calls per second. Max value based on account service quota. Default value of `1`.
  final pulumi.Input<int?>? cpsLimit,

  /// The default caller ID phone number.
  final pulumi.Input<String?>? defaultPhoneNumber,

  /// When termination settings are disabled, outbound calls can not be made.
  final pulumi.Input<bool?>? disabled,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The Amazon Chime Voice Connector ID.
  required final pulumi.Input<String> voiceConnectorId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'callingRegions': callingRegions,
      'cidrAllowLists': cidrAllowLists,
      'cpsLimit': ?cpsLimit,
      'defaultPhoneNumber': ?defaultPhoneNumber,
      'disabled': ?disabled,
      'region': ?region,
      'voiceConnectorId': voiceConnectorId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      callingRegions: pulumi.decodeInput(
        map['callingRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cidrAllowLists: pulumi.decodeInput(
        map['cidrAllowLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cpsLimit: pulumi.decodeOptionalInput(map['cpsLimit'], pulumi.decodeInt),
      defaultPhoneNumber: pulumi.decodeOptionalInput(
        map['defaultPhoneNumber'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      voiceConnectorId: pulumi.decodeInput(
        map['voiceConnectorId'],
        pulumi.decodeString,
      ),
    );
  }
}
