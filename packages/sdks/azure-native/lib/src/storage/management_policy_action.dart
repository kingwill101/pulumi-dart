// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_policy_base_blob.dart';
import 'management_policy_snap_shot.dart';
import 'management_policy_version.dart';

/// Actions are applied to the filtered blobs when the execution condition is met.
class const ManagementPolicyAction({
  /// The management policy action for base blob
  final pulumi.Input<ManagementPolicyBaseBlob?>? baseBlob,

  /// The management policy action for snapshot
  final pulumi.Input<ManagementPolicySnapShot?>? snapshot,

  /// The management policy action for version
  final pulumi.Input<ManagementPolicyVersion?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseBlob':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementPolicyBaseBlob,
            Map<String, dynamic>
          >(baseBlob, (value) => value.toMap()),
      'snapshot':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementPolicySnapShot,
            Map<String, dynamic>
          >(snapshot, (value) => value.toMap()),
      'version':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementPolicyVersion,
            Map<String, dynamic>
          >(version, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseBlob: pulumi.decodeOptionalObjectInput(
        map['baseBlob'],
        ManagementPolicyBaseBlob.fromMap,
      ),
      snapshot: pulumi.decodeOptionalObjectInput(
        map['snapshot'],
        ManagementPolicySnapShot.fromMap,
      ),
      version: pulumi.decodeOptionalObjectInput(
        map['version'],
        ManagementPolicyVersion.fromMap,
      ),
    );
  }
}
