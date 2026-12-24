// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'business_process_identifier_response.dart';
import 'business_process_mapping_item_response.dart';
import 'business_process_stage_response.dart';
import 'system_data_response.dart';

/// Result data returned by getBusinessProcess.
class const GetBusinessProcessResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The business process mapping.
  final Map<String, BusinessProcessMappingItemResponse>? businessProcessMapping,

  /// The business process stages.
  final Map<String, BusinessProcessStageResponse>? businessProcessStages,

  /// The description of the business process.
  final String? description,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The business process identifier.
  final BusinessProcessIdentifierResponse? identifier,

  /// The name of the resource
  final String? name,

  /// The status of the last operation.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The table name of the business process.
  final String? tableName,

  /// The tracking data store reference name.
  final String? trackingDataStoreReferenceName,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The version of the business process.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'businessProcessMapping': ?switch (businessProcessMapping) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            BusinessProcessMappingItemResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'businessProcessStages': ?switch (businessProcessStages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            BusinessProcessStageResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'id': ?id,
      'identifier': ?identifier?.toMap(),
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tableName': ?tableName,
      'trackingDataStoreReferenceName': ?trackingDataStoreReferenceName,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      businessProcessMapping: pulumi.decodeOptional(
        map['businessProcessMapping'],
        (value) => pulumi.decodeObjectMap(
          value,
          BusinessProcessMappingItemResponse.fromMap,
        ),
      ),
      businessProcessStages: pulumi.decodeOptional(
        map['businessProcessStages'],
        (value) =>
            pulumi.decodeObjectMap(value, BusinessProcessStageResponse.fromMap),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identifier: pulumi.decodeNullableObject(
        map['identifier'],
        BusinessProcessIdentifierResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tableName: pulumi.decodeOptional(map['tableName'], pulumi.decodeString),
      trackingDataStoreReferenceName: pulumi.decodeOptional(
        map['trackingDataStoreReferenceName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
