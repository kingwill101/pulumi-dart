// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getGroupsOperation.
class const GetGroupsOperationResult({
  /// If the assessments are in running state.
  final bool? areAssessmentsRunning,

  /// List of References to Assessments created on this group.
  final List<String>? assessments,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Time when this group was created. Date-Time represented in ISO-8601 format.
  final String? createdTimestamp,

  /// Whether the group has been created and is valid.
  final String? groupStatus,

  /// The type of group.
  final String? groupType,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Number of machines part of this group.
  final int? machineCount,

  /// The name of the resource
  final String? name,

  /// The status of the last operation.
  final String? provisioningState,

  /// List of assessment types supported on this group.
  final List<String>? supportedAssessmentTypes,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Time when this group was last updated. Date-Time represented in ISO-8601 format.
  final String? updatedTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'areAssessmentsRunning': ?areAssessmentsRunning,
      'assessments': ?assessments,
      'azureApiVersion': ?azureApiVersion,
      'createdTimestamp': ?createdTimestamp,
      'groupStatus': ?groupStatus,
      'groupType': ?groupType,
      'id': ?id,
      'machineCount': ?machineCount,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'supportedAssessmentTypes': ?supportedAssessmentTypes,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'updatedTimestamp': ?updatedTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      areAssessmentsRunning: pulumi.decodeOptional(
        map['areAssessmentsRunning'],
        pulumi.decodeBool,
      ),
      assessments: pulumi.decodeOptional(
        map['assessments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdTimestamp: pulumi.decodeOptional(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      groupStatus: pulumi.decodeOptional(
        map['groupStatus'],
        pulumi.decodeString,
      ),
      groupType: pulumi.decodeOptional(map['groupType'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      machineCount: pulumi.decodeOptional(
        map['machineCount'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      supportedAssessmentTypes: pulumi.decodeOptional(
        map['supportedAssessmentTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedTimestamp: pulumi.decodeOptional(
        map['updatedTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
