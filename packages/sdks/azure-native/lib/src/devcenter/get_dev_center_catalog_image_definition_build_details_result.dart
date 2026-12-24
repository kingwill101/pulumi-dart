// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_creation_error_details_response.dart';
import 'image_definition_build_task_group_response.dart';
import 'image_reference_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDevCenterCatalogImageDefinitionBuildDetails.
class const GetDevCenterCatalogImageDefinitionBuildDetailsResult({
  /// End time of the task group.
  final String? endTime,

  /// Details for image creation error. Populated when the image creation is not successful.
  final ImageCreationErrorDetailsResponse? errorDetails,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The specific image version used by the build.
  final ImageReferenceResponse? imageReference,

  /// The name of the resource
  final String? name,

  /// Start time of the task group.
  final String? startTime,

  /// The status of the build.
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The list of task groups executed during the image definition build.
  final List<ImageDefinitionBuildTaskGroupResponse>? taskGroups,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'errorDetails': ?errorDetails?.toMap(),
      'id': ?id,
      'imageReference': ?imageReference?.toMap(),
      'name': ?name,
      'startTime': ?startTime,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'taskGroups': ?switch (taskGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ImageDefinitionBuildTaskGroupResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      errorDetails: pulumi.decodeNullableObject(
        map['errorDetails'],
        ImageCreationErrorDetailsResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageReference: pulumi.decodeNullableObject(
        map['imageReference'],
        ImageReferenceResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      taskGroups: pulumi.decodeOptional(
        map['taskGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ImageDefinitionBuildTaskGroupResponse.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
