// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getPolicy.
class const GetPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The creation date of the policy.
  final String? createdDate,

  /// The description of the policy.
  final String? description,

  /// The evaluator type of the policy (i.e. AllowedValuesPolicy, MaxValuePolicy).
  final String? evaluatorType,

  /// The fact data of the policy.
  final String? factData,

  /// The fact name of the policy (e.g. LabVmCount, LabVmSize, MaxVmsAllowedPerLab, etc.
  final String? factName,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The location of the resource.
  final String? location,

  /// The name of the resource
  final String? name,

  /// The provisioning status of the resource.
  final String? provisioningState,

  /// The status of the policy.
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The tags of the resource.
  final Map<String, String>? tags,

  /// The threshold of the policy (i.e. a number for MaxValuePolicy, and a JSON array of values for AllowedValuesPolicy).
  final String? threshold,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The unique immutable identifier of a resource (Guid).
  final String? uniqueIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdDate': ?createdDate,
      'description': ?description,
      'evaluatorType': ?evaluatorType,
      'factData': ?factData,
      'factName': ?factName,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'threshold': ?threshold,
      'type': ?type,
      'uniqueIdentifier': ?uniqueIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      evaluatorType: pulumi.decodeOptional(
        map['evaluatorType'],
        pulumi.decodeString,
      ),
      factData: pulumi.decodeOptional(map['factData'], pulumi.decodeString),
      factName: pulumi.decodeOptional(map['factName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      threshold: pulumi.decodeOptional(map['threshold'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uniqueIdentifier: pulumi.decodeOptional(
        map['uniqueIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
