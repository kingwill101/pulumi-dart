// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getEvidence.
class const GetEvidenceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Control id.
  final String? controlId,

  /// Evidence type.
  final String? evidenceType,

  /// Extra data considered as evidence.
  final String? extraData,

  /// The path of the file in storage.
  final String? filePath,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Azure lifecycle management
  final String? provisioningState,

  /// Responsibility id.
  final String? responsibilityId,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'controlId': ?controlId,
      'evidenceType': ?evidenceType,
      'extraData': ?extraData,
      'filePath': ?filePath,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'responsibilityId': ?responsibilityId,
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
      controlId: pulumi.decodeOptional(map['controlId'], pulumi.decodeString),
      evidenceType: pulumi.decodeOptional(
        map['evidenceType'],
        pulumi.decodeString,
      ),
      extraData: pulumi.decodeOptional(map['extraData'], pulumi.decodeString),
      filePath: pulumi.decodeOptional(map['filePath'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      responsibilityId: pulumi.decodeOptional(
        map['responsibilityId'],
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
