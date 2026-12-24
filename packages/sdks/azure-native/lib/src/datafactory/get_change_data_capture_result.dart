// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'change_data_capture_folder_response.dart';
import 'mapper_policy_response.dart';
import 'mapper_source_connections_info_response.dart';
import 'mapper_target_connections_info_response.dart';
import 'system_data_response.dart';

/// Result data returned by getChangeDataCapture.
class const GetChangeDataCaptureResult({
  /// A boolean to determine if the vnet configuration needs to be overwritten.
  final bool? allowVNetOverride,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The description of the change data capture.
  final String? description,

  /// "If etag is provided in the response body, it may also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.")
  final String? etag,

  /// The folder that this CDC is in. If not specified, CDC will appear at the root level.
  final ChangeDataCaptureFolderResponse? folder,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// CDC policy
  final MapperPolicyResponse? policy,

  /// List of sources connections that can be used as sources in the CDC.
  final List<MapperSourceConnectionsInfoResponse>? sourceConnectionsInfo,

  /// Status of the CDC as to if it is running or stopped.
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// List of target connections that can be used as sources in the CDC.
  final List<MapperTargetConnectionsInfoResponse>? targetConnectionsInfo,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowVNetOverride': ?allowVNetOverride,
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'etag': ?etag,
      'folder': ?folder?.toMap(),
      'id': ?id,
      'name': ?name,
      'policy': ?policy?.toMap(),
      'sourceConnectionsInfo': ?switch (sourceConnectionsInfo) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            MapperSourceConnectionsInfoResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'targetConnectionsInfo': ?switch (targetConnectionsInfo) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            MapperTargetConnectionsInfoResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowVNetOverride: pulumi.decodeOptional(
        map['allowVNetOverride'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      folder: pulumi.decodeNullableObject(
        map['folder'],
        ChangeDataCaptureFolderResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policy: pulumi.decodeNullableObject(
        map['policy'],
        MapperPolicyResponse.fromMap,
      ),
      sourceConnectionsInfo: pulumi.decodeOptional(
        map['sourceConnectionsInfo'],
        (value) => pulumi.decodeObjectList(
          value,
          MapperSourceConnectionsInfoResponse.fromMap,
        ),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      targetConnectionsInfo: pulumi.decodeOptional(
        map['targetConnectionsInfo'],
        (value) => pulumi.decodeObjectList(
          value,
          MapperTargetConnectionsInfoResponse.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
