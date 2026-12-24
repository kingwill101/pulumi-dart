// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ActionGatewayToolbelt resources.
class const ActionGatewayToolbeltState({
  /// When the toolbelt was created.
  final pulumi.Input<String?>? createdAt,

  /// A description of the toolbelt, at most 255 bytes. Changing this forces a new toolbelt.
  final pulumi.Input<String?>? description,

  /// A human-readable label for the toolbelt, at most 128 bytes. Changing this forces a new toolbelt.
  final pulumi.Input<String?>? displayName,

  /// The name of the toolbelt, unique among your team's active toolbelts. It must start with a lowercase letter and contain at most 64 characters from `[a-z0-9_-]`. `search` is reserved. Changing this forces a new toolbelt.
  final pulumi.Input<String?>? name,

  /// The members of the current version, each pinned as `&lt;tool_slug&gt;@&lt;version&gt;`.
  final pulumi.Input<List<String>?>? pinnedTools,

  /// The version-pinned reference to the toolbelt, such as `search-toolbelt@2`. Sessions reference it as `toolbelt:&lt;reference&gt;`.
  final pulumi.Input<String?>? reference,

  /// The reference to the latest version of the toolbelt.
  final pulumi.Input<String?>? referenceLatest,

  /// The status of the toolbelt.
  final pulumi.Input<String?>? status,

  /// The number of tools in the toolbelt.
  final pulumi.Input<int?>? toolCount,

  /// The catalog tool slugs in the toolbelt, such as `exaWebSearch`. Each may be pinned as `&lt;tool_slug&gt;@&lt;version&gt;`, and a pin must equal the tool's current released version. An unpinned tool is pinned to its current released version when it is added. Changing the tools creates a new version of the toolbelt.
  final pulumi.Input<List<String>?>? tools,

  /// When the toolbelt was last modified.
  final pulumi.Input<String?>? updatedAt,

  /// The current version of the toolbelt.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'description': ?description,
      'displayName': ?displayName,
      'name': ?name,
      'pinnedTools': ?pinnedTools,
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
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pinnedTools: pulumi.decodeOptionalInput(
        map['pinnedTools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      reference: pulumi.decodeOptionalInput(
        map['reference'],
        pulumi.decodeString,
      ),
      referenceLatest: pulumi.decodeOptionalInput(
        map['referenceLatest'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      toolCount: pulumi.decodeOptionalInput(map['toolCount'], pulumi.decodeInt),
      tools: pulumi.decodeOptionalInput(
        map['tools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
