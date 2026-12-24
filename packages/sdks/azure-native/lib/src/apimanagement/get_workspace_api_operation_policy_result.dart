// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkspaceApiOperationPolicy.
class GetWorkspaceApiOperationPolicyResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Format of the policyContent.
  final String? format;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// The name of the resource
  final String? name;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Contents of the Policy as defined by the format.
  final String? value;

  /// Creates a new [GetWorkspaceApiOperationPolicyResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [format] Format of the policyContent.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [name] The name of the resource
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [value] Contents of the Policy as defined by the format.
  new({
    this.azureApiVersion,
    String? format,
    this.id,
    this.name,
    this.type,
    this.value,
  }) : format = format ?? 'xml';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'format': ?format,
      'id': ?id,
      'name': ?name,
      'type': ?type,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptional(map['format'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
    );
  }
}
