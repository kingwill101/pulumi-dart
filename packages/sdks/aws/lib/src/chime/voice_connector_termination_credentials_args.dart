// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'voice_connector_termination_credentials_credential.dart';

/// {@template pulumi_chime_voice_connector_termination_credentials_voice_connector_termination_credentials_args_doc}
/// The set of arguments for VoiceConnectorTerminationCredentials.
/// {@endtemplate}
/// {@macro pulumi_chime_voice_connector_termination_credentials_voice_connector_termination_credentials_args_doc}
class const VoiceConnectorTerminationCredentialsArgs({
  /// List of termination SIP credentials.
  required final pulumi.Input<
    List<VoiceConnectorTerminationCredentialsCredential>
  >
  credentials,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Amazon Chime Voice Connector ID.
  required final pulumi.Input<String> voiceConnectorId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentials':
          pulumi.Input.mapInputValue<
            List<VoiceConnectorTerminationCredentialsCredential>,
            List<Map<String, dynamic>>
          >(
            credentials,
            (value) =>
                pulumi.Input.encodeList<
                  VoiceConnectorTerminationCredentialsCredential,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'voiceConnectorId': voiceConnectorId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentials: pulumi.decodeInput(
        map['credentials'],
        (value) => pulumi.decodeObjectList(
          value,
          VoiceConnectorTerminationCredentialsCredential.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      voiceConnectorId: pulumi.decodeInput(
        map['voiceConnectorId'],
        pulumi.decodeString,
      ),
    );
  }
}
