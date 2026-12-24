// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_enterpriseknowledgegraph_get_enterprise_knowledge_graph_args_doc}
/// Arguments for getEnterpriseKnowledgeGraph.
/// {@endtemplate}
/// {@macro pulumi_enterpriseknowledgegraph_get_enterprise_knowledge_graph_args_doc}
class const GetEnterpriseKnowledgeGraphArgs({
  /// The name of the EnterpriseKnowledgeGraph resource group in the user subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the EnterpriseKnowledgeGraph resource.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
