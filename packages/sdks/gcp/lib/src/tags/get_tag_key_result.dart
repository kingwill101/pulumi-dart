// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTagKey.
class const GetTagKeyResult({
  /// Regular expression constraint for dynamic tag values, follows RE2 syntax. If present, it implicitly allows dynamic values (constrained by the regex).
  final String? allowedValuesRegex,

  /// Creation time.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final String? createTime,
  final String? description,

  /// an identifier for the resource with format `tagKeys/{{name}}`
  final String? id,

  /// The generated numeric id for the TagKey.
  final String? name,

  /// Namespaced name of the TagKey which is in the format `{parentNamespace}/{shortName}`.
  final String? namespacedName,
  final String? parent,
  final String? shortName,

  /// Update time.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedValuesRegex': ?allowedValuesRegex,
      'createTime': ?createTime,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'namespacedName': ?namespacedName,
      'parent': ?parent,
      'shortName': ?shortName,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedValuesRegex: pulumi.decodeOptional(
        map['allowedValuesRegex'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namespacedName: pulumi.decodeOptional(
        map['namespacedName'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
      shortName: pulumi.decodeOptional(map['shortName'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
