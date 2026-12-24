// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_nfs_target_response.dart';
import 'clfs_target_response.dart';
import 'namespace_junction_response.dart';
import 'nfs3_target_response.dart';
import 'system_data_response.dart';
import 'unknown_target_response.dart';

/// Result data returned by getStorageTarget.
class const GetStorageTargetResult({
  /// The percentage of cache space allocated for this storage target
  final int? allocationPercentage,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Properties when targetType is blobNfs.
  final BlobNfsTargetResponse? blobNfs,

  /// Properties when targetType is clfs.
  final ClfsTargetResponse? clfs,

  /// Resource ID of the Storage Target.
  final String? id,

  /// List of cache namespace junctions to target for namespace associations.
  final List<NamespaceJunctionResponse>? junctions,

  /// Region name string.
  final String? location,

  /// Name of the Storage Target.
  final String? name,

  /// Properties when targetType is nfs3.
  final Nfs3TargetResponse? nfs3,

  /// ARM provisioning state, see https://github.com/Azure/azure-resource-manager-rpc/blob/master/v1.0/Addendum.md#provisioningstate-property
  final String? provisioningState,

  /// Storage target operational state.
  final String? state,

  /// The system meta data relating to this resource.
  final SystemDataResponse? systemData,

  /// Type of the Storage Target.
  final String? targetType,

  /// Type of the Storage Target; Microsoft.StorageCache/Cache/StorageTarget
  final String? type,

  /// Properties when targetType is unknown.
  final UnknownTargetResponse? unknown,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationPercentage': ?allocationPercentage,
      'azureApiVersion': ?azureApiVersion,
      'blobNfs': ?blobNfs?.toMap(),
      'clfs': ?clfs?.toMap(),
      'id': ?id,
      'junctions': ?switch (junctions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NamespaceJunctionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'nfs3': ?nfs3?.toMap(),
      'provisioningState': ?provisioningState,
      'state': ?state,
      'systemData': ?systemData?.toMap(),
      'targetType': ?targetType,
      'type': ?type,
      'unknown': ?unknown?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationPercentage: pulumi.decodeOptional(
        map['allocationPercentage'],
        pulumi.decodeInt,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      blobNfs: pulumi.decodeNullableObject(
        map['blobNfs'],
        BlobNfsTargetResponse.fromMap,
      ),
      clfs: pulumi.decodeNullableObject(
        map['clfs'],
        ClfsTargetResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      junctions: pulumi.decodeOptional(
        map['junctions'],
        (value) =>
            pulumi.decodeObjectList(value, NamespaceJunctionResponse.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nfs3: pulumi.decodeNullableObject(
        map['nfs3'],
        Nfs3TargetResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      targetType: pulumi.decodeOptional(map['targetType'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      unknown: pulumi.decodeNullableObject(
        map['unknown'],
        UnknownTargetResponse.fromMap,
      ),
    );
  }
}
