// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventhub_get_namespace_network_rule_set_args_doc}
/// Arguments for getNamespaceNetworkRuleSet.
/// {@endtemplate}
/// {@macro pulumi_eventhub_get_namespace_network_rule_set_args_doc}
class const GetNamespaceNetworkRuleSetArgs({
  /// The Namespace name
  required final pulumi.Input<String> namespaceName,

  /// Name of the resource group within the azure subscription.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
