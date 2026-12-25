import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getMessagingTopic.
class const GetMessagingTopicResult({
  final String? createdAt,
  final String? id,
  final String? name,
  final String? projectId,
  final List<String>? subscribes,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'id': ?id,
      'name': ?name,
      'projectId': ?projectId,
      'subscribes': ?subscribes,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      subscribes: pulumi.decodeOptional(
        map['subscribes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
