// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_knowledge_graph_properties_response.dart';
import 'sku_response.dart';

/// Result data returned by getEnterpriseKnowledgeGraph.
class const GetEnterpriseKnowledgeGraphResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Specifies the resource ID.
  final String? id,

  /// Specifies the location of the resource.
  final String? location,

  /// Specifies the name of the resource.
  final String? name,

  /// The set of properties specific to EnterpriseKnowledgeGraph resource
  final EnterpriseKnowledgeGraphPropertiesResponse? properties,

  /// Gets or sets the SKU of the resource.
  final SkuResponse? sku,

  /// Contains resource tags defined as key/value pairs.
  final Map<String, String>? tags,

  /// Specifies the type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'sku': ?sku?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        EnterpriseKnowledgeGraphPropertiesResponse.fromMap,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
