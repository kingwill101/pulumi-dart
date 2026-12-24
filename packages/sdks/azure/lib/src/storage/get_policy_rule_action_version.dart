// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPolicyRuleActionVersion({
  /// The age in days after creation to tier blob version to archive storage.
  required final pulumi.Input<int> changeTierToArchiveAfterDaysSinceCreation,

  /// The age in days after creation to tier blob version to cool storage.
  required final pulumi.Input<int> changeTierToCoolAfterDaysSinceCreation,

  /// The age in days after creation to delete the blob version.
  required final pulumi.Input<int> deleteAfterDaysSinceCreation,

  /// The age in days after last tier change to the blobs to skip to be archived.
  required final pulumi.Input<int>
  tierToArchiveAfterDaysSinceLastTierChangeGreaterThan,

  /// Optional The age in days after creation to cold storage. Supports blob currently at Hot tier.
  required final pulumi.Input<int> tierToColdAfterDaysSinceCreationGreaterThan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changeTierToArchiveAfterDaysSinceCreation':
          changeTierToArchiveAfterDaysSinceCreation,
      'changeTierToCoolAfterDaysSinceCreation':
          changeTierToCoolAfterDaysSinceCreation,
      'deleteAfterDaysSinceCreation': deleteAfterDaysSinceCreation,
      'tierToArchiveAfterDaysSinceLastTierChangeGreaterThan':
          tierToArchiveAfterDaysSinceLastTierChangeGreaterThan,
      'tierToColdAfterDaysSinceCreationGreaterThan':
          tierToColdAfterDaysSinceCreationGreaterThan,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changeTierToArchiveAfterDaysSinceCreation: pulumi.decodeInput(
        map['changeTierToArchiveAfterDaysSinceCreation'],
        pulumi.decodeInt,
      ),
      changeTierToCoolAfterDaysSinceCreation: pulumi.decodeInput(
        map['changeTierToCoolAfterDaysSinceCreation'],
        pulumi.decodeInt,
      ),
      deleteAfterDaysSinceCreation: pulumi.decodeInput(
        map['deleteAfterDaysSinceCreation'],
        pulumi.decodeInt,
      ),
      tierToArchiveAfterDaysSinceLastTierChangeGreaterThan: pulumi.decodeInput(
        map['tierToArchiveAfterDaysSinceLastTierChangeGreaterThan'],
        pulumi.decodeInt,
      ),
      tierToColdAfterDaysSinceCreationGreaterThan: pulumi.decodeInput(
        map['tierToColdAfterDaysSinceCreationGreaterThan'],
        pulumi.decodeInt,
      ),
    );
  }
}
