// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagementPolicyRuleActionsVersion({
  /// The age in days after creation to tier blob version to archive storage. Must be between `0` and `99999`. Defaults to `-1`.
  final pulumi.Input<int?>? changeTierToArchiveAfterDaysSinceCreation,

  /// The age in days creation create to tier blob version to cool storage. Must be between `0` and `99999`. Defaults to `-1`.
  final pulumi.Input<int?>? changeTierToCoolAfterDaysSinceCreation,

  /// The age in days after creation to delete the blob version. Must be between `0` and `99999`. Defaults to `-1`.
  final pulumi.Input<int?>? deleteAfterDaysSinceCreation,

  /// The age in days after last tier change to the blobs to skip to be archived. Must be between `0` and `99999`. Defaults to `-1`.
  final pulumi.Input<int?>?
  tierToArchiveAfterDaysSinceLastTierChangeGreaterThan,

  /// The age in days after creation to cold storage. Supports blob currently at Hot tier. Must be between `0` and `99999`. Defaults to `-1`.
  final pulumi.Input<int?>? tierToColdAfterDaysSinceCreationGreaterThan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changeTierToArchiveAfterDaysSinceCreation':
          ?changeTierToArchiveAfterDaysSinceCreation,
      'changeTierToCoolAfterDaysSinceCreation':
          ?changeTierToCoolAfterDaysSinceCreation,
      'deleteAfterDaysSinceCreation': ?deleteAfterDaysSinceCreation,
      'tierToArchiveAfterDaysSinceLastTierChangeGreaterThan':
          ?tierToArchiveAfterDaysSinceLastTierChangeGreaterThan,
      'tierToColdAfterDaysSinceCreationGreaterThan':
          ?tierToColdAfterDaysSinceCreationGreaterThan,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changeTierToArchiveAfterDaysSinceCreation: pulumi.decodeOptionalInput(
        map['changeTierToArchiveAfterDaysSinceCreation'],
        pulumi.decodeInt,
      ),
      changeTierToCoolAfterDaysSinceCreation: pulumi.decodeOptionalInput(
        map['changeTierToCoolAfterDaysSinceCreation'],
        pulumi.decodeInt,
      ),
      deleteAfterDaysSinceCreation: pulumi.decodeOptionalInput(
        map['deleteAfterDaysSinceCreation'],
        pulumi.decodeInt,
      ),
      tierToArchiveAfterDaysSinceLastTierChangeGreaterThan: pulumi
          .decodeOptionalInput(
            map['tierToArchiveAfterDaysSinceLastTierChangeGreaterThan'],
            pulumi.decodeInt,
          ),
      tierToColdAfterDaysSinceCreationGreaterThan: pulumi.decodeOptionalInput(
        map['tierToColdAfterDaysSinceCreationGreaterThan'],
        pulumi.decodeInt,
      ),
    );
  }
}
