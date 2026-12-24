// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cognitive_account_connection_custom_keys_account_connection_custom_keys_args_doc}
/// The set of arguments for AccountConnectionCustomKeys.
/// {@endtemplate}
/// {@macro pulumi_cognitive_account_connection_custom_keys_account_connection_custom_keys_args_doc}
class const AccountConnectionCustomKeysArgs({
  /// The category of the connection. Possible values are `CustomKeys`, `RemoteA2A`, and `RemoteTool`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> category,

  /// The ID of the Cognitive Services Account. Changing this forces a new resource to be created.
  required final pulumi.Input<String> cognitiveAccountId,

  /// A mapping of custom keys for authentication. All values in this map are sensitive.
  required final pulumi.Input<Map<String, String>> customKeys,

  /// A mapping of metadata key-value pairs for the connection.
  ///
  /// &gt; **Note:** To determine the `metadata` shape for a connection category, create an equivalent connection in the Foundry portal, retrieve its resource ID, then inspect it with `az rest --method get --url "{connection_resource_id}?api-version=2026-03-01"`.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The name of the Cognitive Services Account Connection. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The target endpoint or resource for the connection.
  required final pulumi.Input<String> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'cognitiveAccountId': cognitiveAccountId,
      'customKeys': customKeys,
      'metadata': ?metadata,
      'name': ?name,
      'target': target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      cognitiveAccountId: pulumi.decodeInput(
        map['cognitiveAccountId'],
        pulumi.decodeString,
      ),
      customKeys: pulumi.decodeInput(
        map['customKeys'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
    );
  }
}
