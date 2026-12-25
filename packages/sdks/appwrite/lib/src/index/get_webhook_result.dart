import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWebhook.
class const GetWebhookResult({
  final String? createdAt,
  final bool? enabled,
  final List<String>? events,
  final String? id,
  final String? name,
  final String? projectId,
  final bool? tls,
  final String? updatedAt,
  final String? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'enabled': ?enabled,
      'events': ?events,
      'id': ?id,
      'name': ?name,
      'projectId': ?projectId,
      'tls': ?tls,
      'updatedAt': ?updatedAt,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      events: pulumi.decodeOptional(
        map['events'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      tls: pulumi.decodeOptional(map['tls'], pulumi.decodeBool),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
    );
  }
}
