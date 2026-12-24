// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getSynapseWorkspaceSqlPoolTableDataSetMapping.
class const GetSynapseWorkspaceSqlPoolTableDataSetMappingResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The id of the source data set.
  final String? dataSetId,

  /// Gets the status of the data set mapping.
  final String? dataSetMappingStatus,

  /// The resource id of the azure resource
  final String? id,

  /// Kind of data set mapping.
  /// Expected value is 'SynapseWorkspaceSqlPoolTable'.
  final String? kind,

  /// Name of the azure resource
  final String? name,

  /// Provisioning state of the data set mapping.
  final String? provisioningState,

  /// Resource id of the Synapse Workspace SQL Pool Table
  final String? synapseWorkspaceSqlPoolTableResourceId,

  /// System Data of the Azure resource.
  final SystemDataResponse? systemData,

  /// Type of the azure resource
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dataSetId': ?dataSetId,
      'dataSetMappingStatus': ?dataSetMappingStatus,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'synapseWorkspaceSqlPoolTableResourceId':
          ?synapseWorkspaceSqlPoolTableResourceId,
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
      dataSetId: pulumi.decodeOptional(map['dataSetId'], pulumi.decodeString),
      dataSetMappingStatus: pulumi.decodeOptional(
        map['dataSetMappingStatus'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      synapseWorkspaceSqlPoolTableResourceId: pulumi.decodeOptional(
        map['synapseWorkspaceSqlPoolTableResourceId'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
