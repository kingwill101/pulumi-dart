// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Document source settings. Supported features: SMART_REPLY, SMART_COMPOSE.
class const GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfigDocumentQuerySourceResponse({
  /// Knowledge documents to query from. Format: `projects//locations//knowledgeBases//documents/`. Currently, only one document is supported.
  required final pulumi.Input<List<String>> documents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'documents': documents};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      documents: pulumi.decodeInput(
        map['documents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
