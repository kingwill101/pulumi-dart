// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getKnowledgeBase.
class const GetKnowledgeBaseResult({
  /// The display name of the knowledge base. The name must be 1024 bytes or less; otherwise, the creation request fails.
  final String? displayName,

  /// Language which represents the KnowledgeBase. When the KnowledgeBase is created/updated, expect this to be present for non en-us languages. When unspecified, the default language code en-us applies.
  final String? languageCode,

  /// The knowledge base resource name. The name must be empty when creating a knowledge base. Format: `projects//locations//knowledgeBases/`.
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'languageCode': ?languageCode,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      languageCode: pulumi.decodeOptional(
        map['languageCode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
