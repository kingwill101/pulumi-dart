// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VoiceConnectorGroupConnector({
  /// The priority associated with the Amazon Chime Voice Connector, with 1 being the highest priority. Higher priority Amazon Chime Voice Connectors are attempted first.
  required final pulumi.Input<int> priority,

  /// The Amazon Chime Voice Connector ID.
  required final pulumi.Input<String> voiceConnectorId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'priority': priority,
      'voiceConnectorId': voiceConnectorId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      voiceConnectorId: pulumi.decodeInput(
        map['voiceConnectorId'],
        pulumi.decodeString,
      ),
    );
  }
}
