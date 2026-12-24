// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getLien.
class const GetLienCloudresourcemanagerV3Result({
  /// The creation time of this Lien.
  final String? createTime,

  /// A system-generated unique identifier for this Lien. Example: `liens/1234abcd`
  final String? name,

  /// A stable, user-visible/meaningful string identifying the origin of the Lien, intended to be inspected programmatically. Maximum length of 200 characters. Example: 'compute.googleapis.com'
  final String? origin,

  /// A reference to the resource this Lien is attached to. The server will validate the parent against those for which Liens are supported. Example: `projects/1234`
  final String? parent,

  /// Concise user-visible strings indicating why an action cannot be performed on a resource. Maximum length of 200 characters. Example: 'Holds production API key'
  final String? reason,

  /// The types of operations which should be blocked as a result of this Lien. Each value should correspond to an IAM permission. The server will validate the permissions against those for which Liens are supported. An empty list is meaningless and will be rejected. Example: ['resourcemanager.projects.delete']
  final List<String>? restrictions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'name': ?name,
      'origin': ?origin,
      'parent': ?parent,
      'reason': ?reason,
      'restrictions': ?restrictions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      origin: pulumi.decodeOptional(map['origin'], pulumi.decodeString),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
      reason: pulumi.decodeOptional(map['reason'], pulumi.decodeString),
      restrictions: pulumi.decodeOptional(
        map['restrictions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
