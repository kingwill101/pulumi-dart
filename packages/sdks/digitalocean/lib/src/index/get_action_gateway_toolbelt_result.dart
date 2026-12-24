// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getActionGatewayToolbelt.
class const GetActionGatewayToolbeltResult({
  /// When the version was created.
  final String? createdAt,

  /// The description of the toolbelt.
  final String? description,

  /// The human-readable label of the toolbelt.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// The version-pinned reference to the toolbelt, such as `search-toolbelt@2`.
  final String? reference,

  /// The reference to the latest version of the toolbelt.
  final String? referenceLatest,

  /// The status of the toolbelt.
  final String? status,

  /// The number of tools in the toolbelt.
  final int? toolCount,

  /// The members of the version, each pinned as `&lt;tool_slug&gt;@&lt;version&gt;`.
  final List<String>? tools,

  /// When the toolbelt was last modified.
  final String? updatedAt,
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'name': ?name,
      'reference': ?reference,
      'referenceLatest': ?referenceLatest,
      'status': ?status,
      'toolCount': ?toolCount,
      'tools': ?tools,
      'updatedAt': ?updatedAt,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      reference: pulumi.decodeOptional(map['reference'], pulumi.decodeString),
      referenceLatest: pulumi.decodeOptional(
        map['referenceLatest'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      toolCount: pulumi.decodeOptional(map['toolCount'], pulumi.decodeInt),
      tools: pulumi.decodeOptional(
        map['tools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
