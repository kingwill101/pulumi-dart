// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_action_gateway_toolbelt_action_gateway_toolbelt_args_doc}
/// The set of arguments for ActionGatewayToolbelt.
/// {@endtemplate}
/// {@macro pulumi_index_action_gateway_toolbelt_action_gateway_toolbelt_args_doc}
class const ActionGatewayToolbeltArgs({
  /// A description of the toolbelt, at most 255 bytes. Changing this forces a new toolbelt.
  final pulumi.Input<String?>? description,

  /// A human-readable label for the toolbelt, at most 128 bytes. Changing this forces a new toolbelt.
  final pulumi.Input<String?>? displayName,

  /// The name of the toolbelt, unique among your team's active toolbelts. It must start with a lowercase letter and contain at most 64 characters from `[a-z0-9_-]`. `search` is reserved. Changing this forces a new toolbelt.
  final pulumi.Input<String?>? name,

  /// The catalog tool slugs in the toolbelt, such as `exaWebSearch`. Each may be pinned as `&lt;tool_slug&gt;@&lt;version&gt;`, and a pin must equal the tool's current released version. An unpinned tool is pinned to its current released version when it is added. Changing the tools creates a new version of the toolbelt.
  final pulumi.Input<List<String>?>? tools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'name': ?name,
      'tools': ?tools,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tools: pulumi.decodeOptionalInput(
        map['tools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
