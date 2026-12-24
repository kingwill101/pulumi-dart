// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dsc_configuration_association_property_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDscNodeConfiguration.
class const GetDscNodeConfigurationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the configuration of the node.
  final DscConfigurationAssociationPropertyResponse? configuration,

  /// Gets or sets creation time.
  final String? creationTime,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// If a new build version of NodeConfiguration is required.
  final bool? incrementNodeConfigurationBuild,

  /// Gets or sets the last modified time.
  final String? lastModifiedTime,

  /// The name of the resource
  final String? name,

  /// Number of nodes with this node configuration assigned
  final double? nodeCount,

  /// Source of node configuration.
  final String? source,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'configuration': ?configuration?.toMap(),
      'creationTime': ?creationTime,
      'id': ?id,
      'incrementNodeConfigurationBuild': ?incrementNodeConfigurationBuild,
      'lastModifiedTime': ?lastModifiedTime,
      'name': ?name,
      'nodeCount': ?nodeCount,
      'source': ?source,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      configuration: pulumi.decodeNullableObject(
        map['configuration'],
        DscConfigurationAssociationPropertyResponse.fromMap,
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      incrementNodeConfigurationBuild: pulumi.decodeOptional(
        map['incrementNodeConfigurationBuild'],
        pulumi.decodeBool,
      ),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeCount: pulumi.decodeOptional(map['nodeCount'], pulumi.decodeNumber),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
