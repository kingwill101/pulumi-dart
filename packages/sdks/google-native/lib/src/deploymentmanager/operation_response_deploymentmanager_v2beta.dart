// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instances_bulk_insert_operation_metadata_response_deploymentmanager_v2beta.dart';
import 'operation_error_response_deploymentmanager_v2beta.dart';
import 'operation_warnings_item_response_deploymentmanager_v2beta.dart';
import 'set_common_instance_metadata_operation_metadata_response_deploymentmanager_v2beta.dart';

/// Represents an Operation resource. Google Compute Engine has three Operation resources: * [Global](/compute/docs/reference/rest/{$api_version}/globalOperations) * [Regional](/compute/docs/reference/rest/{$api_version}/regionOperations) * [Zonal](/compute/docs/reference/rest/{$api_version}/zoneOperations) You can use an operation resource to manage asynchronous API requests. For more information, read Handling API responses. Operations can be global, regional or zonal. - For global operations, use the `globalOperations` resource. - For regional operations, use the `regionOperations` resource. - For zonal operations, use the `zoneOperations` resource. For more information, read Global, Regional, and Zonal Resources.
class const OperationResponseDeploymentmanagerV2beta({
  /// The value of `requestId` if you provided it in the request. Not present otherwise.
  required final pulumi.Input<String> clientOperationId,

  /// [Deprecated] This field is deprecated.
  required final pulumi.Input<String> creationTimestamp,

  /// A textual description of the operation, which is set when the operation is created.
  required final pulumi.Input<String> description,

  /// The time that this operation was completed. This value is in RFC3339 text format.
  required final pulumi.Input<String> endTime,

  /// If errors are generated during processing of the operation, this field will be populated.
  required final pulumi.Input<OperationErrorResponseDeploymentmanagerV2beta>
  error,

  /// If the operation fails, this field contains the HTTP error message that was returned, such as `NOT FOUND`.
  required final pulumi.Input<String> httpErrorMessage,

  /// If the operation fails, this field contains the HTTP error status code that was returned. For example, a `404` means the resource was not found.
  required final pulumi.Input<int> httpErrorStatusCode,

  /// The time that this operation was requested. This value is in RFC3339 text format.
  required final pulumi.Input<String> insertTime,
  required final pulumi.Input<
    InstancesBulkInsertOperationMetadataResponseDeploymentmanagerV2beta
  >
  instancesBulkInsertOperationMetadata,

  /// Type of the resource. Always `compute#operation` for Operation resources.
  required final pulumi.Input<String> kind,

  /// Name of the operation.
  required final pulumi.Input<String> name,

  /// An ID that represents a group of operations, such as when a group of operations results from a `bulkInsert` API request.
  required final pulumi.Input<String> operationGroupId,

  /// The type of operation, such as `insert`, `update`, or `delete`, and so on.
  required final pulumi.Input<String> operationType,

  /// An optional progress indicator that ranges from 0 to 100. There is no requirement that this be linear or support any granularity of operations. This should not be used to guess when the operation will be complete. This number should monotonically increase as the operation progresses.
  required final pulumi.Input<int> progress,

  /// The URL of the region where the operation resides. Only applicable when performing regional operations.
  required final pulumi.Input<String> region,

  /// Server-defined URL for the resource.
  required final pulumi.Input<String> selfLink,

  /// If the operation is for projects.setCommonInstanceMetadata, this field will contain information on all underlying zonal actions and their state.
  required final pulumi.Input<
    SetCommonInstanceMetadataOperationMetadataResponseDeploymentmanagerV2beta
  >
  setCommonInstanceMetadataOperationMetadata,

  /// The time that this operation was started by the server. This value is in RFC3339 text format.
  required final pulumi.Input<String> startTime,

  /// The status of the operation, which can be one of the following: `PENDING`, `RUNNING`, or `DONE`.
  required final pulumi.Input<String> status,

  /// An optional textual description of the current status of the operation.
  required final pulumi.Input<String> statusMessage,

  /// The unique target ID, which identifies a specific incarnation of the target resource.
  required final pulumi.Input<String> targetId,

  /// The URL of the resource that the operation modifies. For operations related to creating a snapshot, this points to the persistent disk that the snapshot was created from.
  required final pulumi.Input<String> targetLink,

  /// User who requested the operation, for example: `user@example.com` or `alice_smith_identifier (global/workforcePools/example-com-us-employees)`.
  required final pulumi.Input<String> user,

  /// If warning messages are generated during processing of the operation, this field will be populated.
  required final pulumi.Input<
    List<OperationWarningsItemResponseDeploymentmanagerV2beta>
  >
  warnings,

  /// The URL of the zone where the operation resides. Only applicable when performing per-zone operations.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientOperationId': clientOperationId,
      'creationTimestamp': creationTimestamp,
      'description': description,
      'endTime': endTime,
      'error':
          pulumi.Input.mapInputValue<
            OperationErrorResponseDeploymentmanagerV2beta,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'httpErrorMessage': httpErrorMessage,
      'httpErrorStatusCode': httpErrorStatusCode,
      'insertTime': insertTime,
      'instancesBulkInsertOperationMetadata':
          pulumi.Input.mapInputValue<
            InstancesBulkInsertOperationMetadataResponseDeploymentmanagerV2beta,
            Map<String, dynamic>
          >(instancesBulkInsertOperationMetadata, (value) => value.toMap()),
      'kind': kind,
      'name': name,
      'operationGroupId': operationGroupId,
      'operationType': operationType,
      'progress': progress,
      'region': region,
      'selfLink': selfLink,
      'setCommonInstanceMetadataOperationMetadata':
          pulumi.Input.mapInputValue<
            SetCommonInstanceMetadataOperationMetadataResponseDeploymentmanagerV2beta,
            Map<String, dynamic>
          >(
            setCommonInstanceMetadataOperationMetadata,
            (value) => value.toMap(),
          ),
      'startTime': startTime,
      'status': status,
      'statusMessage': statusMessage,
      'targetId': targetId,
      'targetLink': targetLink,
      'user': user,
      'warnings':
          pulumi.Input.mapInputValue<
            List<OperationWarningsItemResponseDeploymentmanagerV2beta>,
            List<Map<String, dynamic>>
          >(
            warnings,
            (value) =>
                pulumi.Input.encodeList<
                  OperationWarningsItemResponseDeploymentmanagerV2beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientOperationId: pulumi.decodeInput(
        map['clientOperationId'],
        pulumi.decodeString,
      ),
      creationTimestamp: pulumi.decodeInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      error: pulumi.decodeObjectInput(
        map['error'],
        OperationErrorResponseDeploymentmanagerV2beta.fromMap,
      ),
      httpErrorMessage: pulumi.decodeInput(
        map['httpErrorMessage'],
        pulumi.decodeString,
      ),
      httpErrorStatusCode: pulumi.decodeInput(
        map['httpErrorStatusCode'],
        pulumi.decodeInt,
      ),
      insertTime: pulumi.decodeInput(map['insertTime'], pulumi.decodeString),
      instancesBulkInsertOperationMetadata: pulumi.decodeObjectInput(
        map['instancesBulkInsertOperationMetadata'],
        InstancesBulkInsertOperationMetadataResponseDeploymentmanagerV2beta
            .fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      operationGroupId: pulumi.decodeInput(
        map['operationGroupId'],
        pulumi.decodeString,
      ),
      operationType: pulumi.decodeInput(
        map['operationType'],
        pulumi.decodeString,
      ),
      progress: pulumi.decodeInput(map['progress'], pulumi.decodeInt),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
      setCommonInstanceMetadataOperationMetadata: pulumi.decodeObjectInput(
        map['setCommonInstanceMetadataOperationMetadata'],
        SetCommonInstanceMetadataOperationMetadataResponseDeploymentmanagerV2beta
            .fromMap,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      targetId: pulumi.decodeInput(map['targetId'], pulumi.decodeString),
      targetLink: pulumi.decodeInput(map['targetLink'], pulumi.decodeString),
      user: pulumi.decodeInput(map['user'], pulumi.decodeString),
      warnings: pulumi.decodeInput(
        map['warnings'],
        (value) => pulumi.decodeObjectList(
          value,
          OperationWarningsItemResponseDeploymentmanagerV2beta.fromMap,
        ),
      ),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
