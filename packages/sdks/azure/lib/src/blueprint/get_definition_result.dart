// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDefinition.
class const GetDefinitionResult({
  /// The description of the Blueprint Definition.
  final String? description,

  /// The display name of the Blueprint Definition.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The timestamp of when this last modification was saved to the Blueprint Definition.
  final String? lastModified,
  final String? name,
  final String? scopeId,

  /// The target scope.
  final String? targetScope,

  /// The timestamp of when this Blueprint Definition was created.
  final String? timeCreated,

  /// A list of versions published for this Blueprint Definition.
  final List<String>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'lastModified': ?lastModified,
      'name': ?name,
      'scopeId': ?scopeId,
      'targetScope': ?targetScope,
      'timeCreated': ?timeCreated,
      'versions': ?versions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastModified: pulumi.decodeOptional(
        map['lastModified'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      scopeId: pulumi.decodeOptional(map['scopeId'], pulumi.decodeString),
      targetScope: pulumi.decodeOptional(
        map['targetScope'],
        pulumi.decodeString,
      ),
      timeCreated: pulumi.decodeOptional(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      versions: pulumi.decodeOptional(
        map['versions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
