// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'voice_connector_termination_credentials_credential.dart';

/// Input properties used for looking up and filtering VoiceConnectorTerminationCredentials resources.
class const VoiceConnectorTerminationCredentialsState({
  /// List of termination SIP credentials.
  final pulumi.Input<List<VoiceConnectorTerminationCredentialsCredential>?>?
  credentials,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Amazon Chime Voice Connector ID.
  final pulumi.Input<String?>? voiceConnectorId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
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
      'voiceConnectorId': ?voiceConnectorId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentials: pulumi.decodeOptionalInput(
        map['credentials'],
        (value) => pulumi.decodeObjectList(
          value,
          VoiceConnectorTerminationCredentialsCredential.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      voiceConnectorId: pulumi.decodeOptionalInput(
        map['voiceConnectorId'],
        pulumi.decodeString,
      ),
    );
  }
}
