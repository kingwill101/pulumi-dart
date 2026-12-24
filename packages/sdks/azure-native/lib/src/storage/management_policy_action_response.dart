// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_policy_base_blob_response.dart';
import 'management_policy_snap_shot_response.dart';
import 'management_policy_version_response.dart';

/// Actions are applied to the filtered blobs when the execution condition is met.
class const ManagementPolicyActionResponse({
  /// The management policy action for base blob
  final pulumi.Input<ManagementPolicyBaseBlobResponse?>? baseBlob,

  /// The management policy action for snapshot
  final pulumi.Input<ManagementPolicySnapShotResponse?>? snapshot,

  /// The management policy action for version
  final pulumi.Input<ManagementPolicyVersionResponse?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseBlob':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementPolicyBaseBlobResponse,
            Map<String, dynamic>
          >(baseBlob, (value) => value.toMap()),
      'snapshot':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementPolicySnapShotResponse,
            Map<String, dynamic>
          >(snapshot, (value) => value.toMap()),
      'version':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementPolicyVersionResponse,
            Map<String, dynamic>
          >(version, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseBlob: pulumi.decodeOptionalObjectInput(
        map['baseBlob'],
        ManagementPolicyBaseBlobResponse.fromMap,
      ),
      snapshot: pulumi.decodeOptionalObjectInput(
        map['snapshot'],
        ManagementPolicySnapShotResponse.fromMap,
      ),
      version: pulumi.decodeOptionalObjectInput(
        map['version'],
        ManagementPolicyVersionResponse.fromMap,
      ),
    );
  }
}
