// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration used for human agent side Dialogflow assist suggestion.
class const GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfigDialogflowQuerySourceHumanAgentSideConfig({
  /// Optional. The name of a dialogflow virtual agent used for intent detection and suggestion triggered by human agent. Format: `projects//locations//agent`.
  final pulumi.Input<String?>? agent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'agent': ?agent};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agent: pulumi.decodeOptionalInput(map['agent'], pulumi.decodeString),
    );
  }
}
