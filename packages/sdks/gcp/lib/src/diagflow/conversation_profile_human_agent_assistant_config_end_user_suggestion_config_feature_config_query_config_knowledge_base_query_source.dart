// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConversationProfileHumanAgentAssistantConfigEndUserSuggestionConfigFeatureConfigQueryConfigKnowledgeBaseQuerySource({
  /// Knowledge bases to query. Format: projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/knowledgeBases/&lt;Knowledge Base ID&gt;.
  required final pulumi.Input<List<String>> knowledgeBases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'knowledgeBases': knowledgeBases};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      knowledgeBases: pulumi.decodeInput(
        map['knowledgeBases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
