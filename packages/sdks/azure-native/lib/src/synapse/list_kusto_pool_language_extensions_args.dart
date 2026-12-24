// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_list_kusto_pool_language_extensions_args_doc}
/// Arguments for listKustoPoolLanguageExtensions.
/// {@endtemplate}
/// {@macro pulumi_synapse_list_kusto_pool_language_extensions_args_doc}
class const ListKustoPoolLanguageExtensionsArgs({
  /// The name of the Kusto pool.
  required final pulumi.Input<String> kustoPoolName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kustoPoolName': kustoPoolName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kustoPoolName: pulumi.decodeInput(
        map['kustoPoolName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
