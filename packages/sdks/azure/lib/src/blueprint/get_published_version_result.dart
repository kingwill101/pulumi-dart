// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPublishedVersion.
class const GetPublishedVersionResult({
  final String? blueprintName,

  /// The description of the Blueprint Published Version
  final String? description,

  /// The display name of the Blueprint Published Version
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? lastModified,
  final String? scopeId,

  /// The target scope
  final String? targetScope,
  final String? timeCreated,

  /// The type of the Blueprint
  final String? type,
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blueprintName': ?blueprintName,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'lastModified': ?lastModified,
      'scopeId': ?scopeId,
      'targetScope': ?targetScope,
      'timeCreated': ?timeCreated,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blueprintName: pulumi.decodeOptional(
        map['blueprintName'],
        pulumi.decodeString,
      ),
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
      scopeId: pulumi.decodeOptional(map['scopeId'], pulumi.decodeString),
      targetScope: pulumi.decodeOptional(
        map['targetScope'],
        pulumi.decodeString,
      ),
      timeCreated: pulumi.decodeOptional(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
