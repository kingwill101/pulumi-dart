// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAgentPlatformAgentsByOpenaiApiKeyAgentChatbotIdentifier({
  /// Chatbot ID
  final pulumi.Input<String?>? chatbotId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'chatbotId': ?chatbotId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chatbotId: pulumi.decodeOptionalInput(
        map['chatbotId'],
        pulumi.decodeString,
      ),
    );
  }
}
