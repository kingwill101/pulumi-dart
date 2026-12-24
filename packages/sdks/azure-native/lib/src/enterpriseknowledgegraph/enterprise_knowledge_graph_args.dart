// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_knowledge_graph_properties.dart';
import 'sku.dart';

/// {@template pulumi_enterpriseknowledgegraph_enterprise_knowledge_graph_args_doc}
/// The set of arguments for EnterpriseKnowledgeGraph.
/// {@endtemplate}
/// {@macro pulumi_enterpriseknowledgegraph_enterprise_knowledge_graph_args_doc}
class const EnterpriseKnowledgeGraphArgs({
  /// Specifies the location of the resource.
  final pulumi.Input<String?>? location,

  /// The set of properties specific to EnterpriseKnowledgeGraph resource
  final pulumi.Input<EnterpriseKnowledgeGraphProperties?>? properties,

  /// The name of the EnterpriseKnowledgeGraph resource group in the user subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the EnterpriseKnowledgeGraph resource.
  final pulumi.Input<String?>? resourceName,

  /// Gets or sets the SKU of the resource.
  final pulumi.Input<Sku?>? sku,

  /// Contains resource tags defined as key/value pairs.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseKnowledgeGraphProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': ?resourceName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        EnterpriseKnowledgeGraphProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
