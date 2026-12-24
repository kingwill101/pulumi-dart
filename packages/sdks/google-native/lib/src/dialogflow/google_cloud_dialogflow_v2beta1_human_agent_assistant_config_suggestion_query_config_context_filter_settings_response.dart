// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings that determine how to filter recent conversation context when generating suggestions.
class const GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfigContextFilterSettingsResponse({
  /// If set to true, the last message from virtual agent (hand off message) and the message before it (trigger message of hand off) are dropped.
  required final pulumi.Input<bool> dropHandoffMessages,

  /// If set to true, all messages from ivr stage are dropped.
  required final pulumi.Input<bool> dropIvrMessages,

  /// If set to true, all messages from virtual agent are dropped.
  required final pulumi.Input<bool> dropVirtualAgentMessages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropHandoffMessages': dropHandoffMessages,
      'dropIvrMessages': dropIvrMessages,
      'dropVirtualAgentMessages': dropVirtualAgentMessages,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropHandoffMessages: pulumi.decodeInput(
        map['dropHandoffMessages'],
        pulumi.decodeBool,
      ),
      dropIvrMessages: pulumi.decodeInput(
        map['dropIvrMessages'],
        pulumi.decodeBool,
      ),
      dropVirtualAgentMessages: pulumi.decodeInput(
        map['dropVirtualAgentMessages'],
        pulumi.decodeBool,
      ),
    );
  }
}
