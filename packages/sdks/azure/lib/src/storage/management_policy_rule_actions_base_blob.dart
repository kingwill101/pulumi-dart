// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagementPolicyRuleActionsBaseBlob({
  /// Whether a blob should automatically be tiered from cool back to hot if it's accessed again after being tiered to cool. Defaults to `false`.
  ///
  /// &gt; **Note:** The `autoTierToHotFromCoolEnabled` must be used together with `tierToCoolAfterDaysSinceLastAccessTimeGreaterThan`.
  final pulumi.Input<bool?>? autoTierToHotFromCoolEnabled,

  /// The age in days after creation to delete the blob. Must be between `0` and `99999`. Defaults to `-1`.
  ///
  /// &gt; **Note:** The `deleteAfterDaysSinceModificationGreaterThan`, `deleteAfterDaysSinceLastAccessTimeGreaterThan` and `deleteAfterDaysSinceCreationGreaterThan` can not be set at the same time.
  ///
  /// &gt; **Note:** The `lastAccessTimeEnabled` must be set to `true` in the `azure.storage.Account` in order to use `tierToCoolAfterDaysSinceLastAccessTimeGreaterThan`, `tierToArchiveAfterDaysSinceLastAccessTimeGreaterThan` and `deleteAfterDaysSinceLastAccessTimeGreaterThan`.
  final pulumi.Input<int?>? deleteAfterDaysSinceCreationGreaterThan,

  /// The age in days after last access time to delete the blob. Must be between `0` and `99999`. Defaults to `-1`.
  final pulumi.Input<int?>? deleteAfterDaysSinceLastAccessTimeGreaterThan,

  /// The age in days after last modification to delete the blob. Must be between `0` and `99999`. Defaults to `-1`.
  final pulumi.Input<int?>? deleteAfterDaysSinceModificationGreaterThan,

  /// The age in days after creation to archive storage. Supports blob currently at Hot or Cool tier. Must be between `0` and `99999`. Defaults to `-1`.
  ///
  /// &gt; **Note:** The `tierToArchiveAfterDaysSinceModificationGreaterThan`, `tierToArchiveAfterDaysSinceLastAccessTimeGreaterThan` and `tierToArchiveAfterDaysSinceCreationGreaterThan` can not be set at the same time.
  final pulumi.Input<int?>? tierToArchiveAfterDaysSinceCreationGreaterThan,

  /// The age in days after last access time to tier blobs to archive storage. Supports blob currently at Hot or Cool tier. Must be between `0` and `99999`. Defaults to `-1`.
  final pulumi.Input<int?>?
  tierToArchiveAfterDaysSinceLastAccessTimeGreaterThan,

  /// The age in days after last tier change to the blobs to skip to be archived. Must be between `0` and `99999`. Defaults to `-1`.
  final pulumi.Input<int?>?
  tierToArchiveAfterDaysSinceLastTierChangeGreaterThan,

  /// The age in days after last modification to tier blobs to archive storage. Supports blob currently at Hot or Cool tier. Must be between `0` and `99999`. Defaults to `-1`.
  final pulumi.Input<int?>? tierToArchiveAfterDaysSinceModificationGreaterThan,

  /// The age in days after creation to cold storage. Supports blob currently at Hot tier. Must be between `0` and `99999`. Defaults to `-1`.
  ///
  /// &gt; **Note:** The `tierToCoolAfterDaysSinceModificationGreaterThan`, `tierToCoolAfterDaysSinceLastAccessTimeGreaterThan` and `tierToCoolAfterDaysSinceCreationGreaterThan` can not be set at the same time.
  final pulumi.Input<int?>? tierToColdAfterDaysSinceCreationGreaterThan,

  /// The age in days after last access time to tier blobs to cold storage. Supports blob currently at Hot tier. Must be between `0` and `99999`. Defaults to `-1`.
  final pulumi.Input<int?>? tierToColdAfterDaysSinceLastAccessTimeGreaterThan,

  /// The age in days after last modification to tier blobs to cold storage. Supports blob currently at Hot tier. Must be between `0` and `99999`. Defaults to `-1`.
  final pulumi.Input<int?>? tierToColdAfterDaysSinceModificationGreaterThan,

  /// The age in days after creation to cool storage. Supports blob currently at Hot tier. Must be between `0` and `99999`. Defaults to `-1`.
  ///
  /// &gt; **Note:** The `tierToCoolAfterDaysSinceModificationGreaterThan`, `tierToCoolAfterDaysSinceLastAccessTimeGreaterThan` and `tierToCoolAfterDaysSinceCreationGreaterThan` can not be set at the same time.
  final pulumi.Input<int?>? tierToCoolAfterDaysSinceCreationGreaterThan,

  /// The age in days after last access time to tier blobs to cool storage. Supports blob currently at Hot tier. Must be between `0` and `99999`. Defaults to `-1`.
  final pulumi.Input<int?>? tierToCoolAfterDaysSinceLastAccessTimeGreaterThan,

  /// The age in days after last modification to tier blobs to cool storage. Supports blob currently at Hot tier. Must be between `0` and `99999`. Defaults to `-1`.
  final pulumi.Input<int?>? tierToCoolAfterDaysSinceModificationGreaterThan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoTierToHotFromCoolEnabled': ?autoTierToHotFromCoolEnabled,
      'deleteAfterDaysSinceCreationGreaterThan':
          ?deleteAfterDaysSinceCreationGreaterThan,
      'deleteAfterDaysSinceLastAccessTimeGreaterThan':
          ?deleteAfterDaysSinceLastAccessTimeGreaterThan,
      'deleteAfterDaysSinceModificationGreaterThan':
          ?deleteAfterDaysSinceModificationGreaterThan,
      'tierToArchiveAfterDaysSinceCreationGreaterThan':
          ?tierToArchiveAfterDaysSinceCreationGreaterThan,
      'tierToArchiveAfterDaysSinceLastAccessTimeGreaterThan':
          ?tierToArchiveAfterDaysSinceLastAccessTimeGreaterThan,
      'tierToArchiveAfterDaysSinceLastTierChangeGreaterThan':
          ?tierToArchiveAfterDaysSinceLastTierChangeGreaterThan,
      'tierToArchiveAfterDaysSinceModificationGreaterThan':
          ?tierToArchiveAfterDaysSinceModificationGreaterThan,
      'tierToColdAfterDaysSinceCreationGreaterThan':
          ?tierToColdAfterDaysSinceCreationGreaterThan,
      'tierToColdAfterDaysSinceLastAccessTimeGreaterThan':
          ?tierToColdAfterDaysSinceLastAccessTimeGreaterThan,
      'tierToColdAfterDaysSinceModificationGreaterThan':
          ?tierToColdAfterDaysSinceModificationGreaterThan,
      'tierToCoolAfterDaysSinceCreationGreaterThan':
          ?tierToCoolAfterDaysSinceCreationGreaterThan,
      'tierToCoolAfterDaysSinceLastAccessTimeGreaterThan':
          ?tierToCoolAfterDaysSinceLastAccessTimeGreaterThan,
      'tierToCoolAfterDaysSinceModificationGreaterThan':
          ?tierToCoolAfterDaysSinceModificationGreaterThan,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoTierToHotFromCoolEnabled: pulumi.decodeOptionalInput(
        map['autoTierToHotFromCoolEnabled'],
        pulumi.decodeBool,
      ),
      deleteAfterDaysSinceCreationGreaterThan: pulumi.decodeOptionalInput(
        map['deleteAfterDaysSinceCreationGreaterThan'],
        pulumi.decodeInt,
      ),
      deleteAfterDaysSinceLastAccessTimeGreaterThan: pulumi.decodeOptionalInput(
        map['deleteAfterDaysSinceLastAccessTimeGreaterThan'],
        pulumi.decodeInt,
      ),
      deleteAfterDaysSinceModificationGreaterThan: pulumi.decodeOptionalInput(
        map['deleteAfterDaysSinceModificationGreaterThan'],
        pulumi.decodeInt,
      ),
      tierToArchiveAfterDaysSinceCreationGreaterThan: pulumi
          .decodeOptionalInput(
            map['tierToArchiveAfterDaysSinceCreationGreaterThan'],
            pulumi.decodeInt,
          ),
      tierToArchiveAfterDaysSinceLastAccessTimeGreaterThan: pulumi
          .decodeOptionalInput(
            map['tierToArchiveAfterDaysSinceLastAccessTimeGreaterThan'],
            pulumi.decodeInt,
          ),
      tierToArchiveAfterDaysSinceLastTierChangeGreaterThan: pulumi
          .decodeOptionalInput(
            map['tierToArchiveAfterDaysSinceLastTierChangeGreaterThan'],
            pulumi.decodeInt,
          ),
      tierToArchiveAfterDaysSinceModificationGreaterThan: pulumi
          .decodeOptionalInput(
            map['tierToArchiveAfterDaysSinceModificationGreaterThan'],
            pulumi.decodeInt,
          ),
      tierToColdAfterDaysSinceCreationGreaterThan: pulumi.decodeOptionalInput(
        map['tierToColdAfterDaysSinceCreationGreaterThan'],
        pulumi.decodeInt,
      ),
      tierToColdAfterDaysSinceLastAccessTimeGreaterThan: pulumi
          .decodeOptionalInput(
            map['tierToColdAfterDaysSinceLastAccessTimeGreaterThan'],
            pulumi.decodeInt,
          ),
      tierToColdAfterDaysSinceModificationGreaterThan: pulumi
          .decodeOptionalInput(
            map['tierToColdAfterDaysSinceModificationGreaterThan'],
            pulumi.decodeInt,
          ),
      tierToCoolAfterDaysSinceCreationGreaterThan: pulumi.decodeOptionalInput(
        map['tierToCoolAfterDaysSinceCreationGreaterThan'],
        pulumi.decodeInt,
      ),
      tierToCoolAfterDaysSinceLastAccessTimeGreaterThan: pulumi
          .decodeOptionalInput(
            map['tierToCoolAfterDaysSinceLastAccessTimeGreaterThan'],
            pulumi.decodeInt,
          ),
      tierToCoolAfterDaysSinceModificationGreaterThan: pulumi
          .decodeOptionalInput(
            map['tierToCoolAfterDaysSinceModificationGreaterThan'],
            pulumi.decodeInt,
          ),
    );
  }
}
