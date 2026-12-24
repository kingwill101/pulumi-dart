// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConversationProfileHumanAgentAssistantConfigEndUserSuggestionConfigFeatureConfigQueryConfigDocumentQuerySource({
  /// Knowledge documents to query from. Format: projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/knowledgeBases/&lt;KnowledgeBase ID&gt;/documents/&lt;Document ID&gt;.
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
