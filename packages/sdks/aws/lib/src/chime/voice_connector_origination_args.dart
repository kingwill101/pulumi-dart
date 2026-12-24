// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'voice_connector_origination_route.dart';

/// {@template pulumi_chime_voice_connector_origination_voice_connector_origination_args_doc}
/// The set of arguments for VoiceConnectorOrigination.
/// {@endtemplate}
/// {@macro pulumi_chime_voice_connector_origination_voice_connector_origination_args_doc}
class const VoiceConnectorOriginationArgs({
  /// When origination settings are disabled, inbound calls are not enabled for your Amazon Chime Voice Connector.
  final pulumi.Input<bool?>? disabled,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Set of call distribution properties defined for your SIP hosts. See route below for more details. Minimum of 1. Maximum of 20.
  required final pulumi.Input<List<VoiceConnectorOriginationRoute>> routes,

  /// The Amazon Chime Voice Connector ID.
  required final pulumi.Input<String> voiceConnectorId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabled': ?disabled,
      'region': ?region,
      'routes':
          pulumi.Input.mapInputValue<
            List<VoiceConnectorOriginationRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  VoiceConnectorOriginationRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'voiceConnectorId': voiceConnectorId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routes: pulumi.decodeInput(
        map['routes'],
        (value) => pulumi.decodeObjectList(
          value,
          VoiceConnectorOriginationRoute.fromMap,
        ),
      ),
      voiceConnectorId: pulumi.decodeInput(
        map['voiceConnectorId'],
        pulumi.decodeString,
      ),
    );
  }
}
