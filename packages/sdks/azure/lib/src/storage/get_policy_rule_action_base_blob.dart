// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPolicyRuleActionBaseBlob({
  /// Whether a blob should automatically be tiered from cool back to hot if it's accessed again after being tiered to cool.
  required final pulumi.Input<bool> autoTierToHotFromCoolEnabled,

  /// The age in days after creation to delete the blob snapshot.
  required final pulumi.Input<int> deleteAfterDaysSinceCreationGreaterThan,

  /// The age in days after last access time to delete the blob.
  required final pulumi.Input<int>
  deleteAfterDaysSinceLastAccessTimeGreaterThan,

  /// The age in days after last modification to delete the blob.
  required final pulumi.Input<int> deleteAfterDaysSinceModificationGreaterThan,

  /// The age in days after creation to archive storage.
  required final pulumi.Input<int>
  tierToArchiveAfterDaysSinceCreationGreaterThan,

  /// The age in days after last access time to tier blobs to archive storage.
  required final pulumi.Input<int>
  tierToArchiveAfterDaysSinceLastAccessTimeGreaterThan,

  /// The age in days after last tier change to the blobs to skip to be archived.
  required final pulumi.Input<int>
  tierToArchiveAfterDaysSinceLastTierChangeGreaterThan,

  /// The age in days after last modification to tier blobs to archive storage.
  required final pulumi.Input<int>
  tierToArchiveAfterDaysSinceModificationGreaterThan,

  /// Optional The age in days after creation to cold storage. Supports blob currently at Hot tier.
  required final pulumi.Input<int> tierToColdAfterDaysSinceCreationGreaterThan,

  /// The age in days after last access time to tier blobs to cold storage. Supports blob currently at Hot tier.
  required final pulumi.Input<int>
  tierToColdAfterDaysSinceLastAccessTimeGreaterThan,

  /// The age in days after last modification to tier blobs to cold storage. Supports blob currently at Hot tier.
  required final pulumi.Input<int>
  tierToColdAfterDaysSinceModificationGreaterThan,

  /// Optional The age in days after creation to cool storage. Supports blob currently at Hot tier.
  required final pulumi.Input<int> tierToCoolAfterDaysSinceCreationGreaterThan,

  /// The age in days after last access time to tier blobs to cool storage. Supports blob currently at Hot tier.
  required final pulumi.Input<int>
  tierToCoolAfterDaysSinceLastAccessTimeGreaterThan,

  /// The age in days after last modification to tier blobs to cool storage. Supports blob currently at Hot tier.
  required final pulumi.Input<int>
  tierToCoolAfterDaysSinceModificationGreaterThan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoTierToHotFromCoolEnabled': autoTierToHotFromCoolEnabled,
      'deleteAfterDaysSinceCreationGreaterThan':
          deleteAfterDaysSinceCreationGreaterThan,
      'deleteAfterDaysSinceLastAccessTimeGreaterThan':
          deleteAfterDaysSinceLastAccessTimeGreaterThan,
      'deleteAfterDaysSinceModificationGreaterThan':
          deleteAfterDaysSinceModificationGreaterThan,
      'tierToArchiveAfterDaysSinceCreationGreaterThan':
          tierToArchiveAfterDaysSinceCreationGreaterThan,
      'tierToArchiveAfterDaysSinceLastAccessTimeGreaterThan':
          tierToArchiveAfterDaysSinceLastAccessTimeGreaterThan,
      'tierToArchiveAfterDaysSinceLastTierChangeGreaterThan':
          tierToArchiveAfterDaysSinceLastTierChangeGreaterThan,
      'tierToArchiveAfterDaysSinceModificationGreaterThan':
          tierToArchiveAfterDaysSinceModificationGreaterThan,
      'tierToColdAfterDaysSinceCreationGreaterThan':
          tierToColdAfterDaysSinceCreationGreaterThan,
      'tierToColdAfterDaysSinceLastAccessTimeGreaterThan':
          tierToColdAfterDaysSinceLastAccessTimeGreaterThan,
      'tierToColdAfterDaysSinceModificationGreaterThan':
          tierToColdAfterDaysSinceModificationGreaterThan,
      'tierToCoolAfterDaysSinceCreationGreaterThan':
          tierToCoolAfterDaysSinceCreationGreaterThan,
      'tierToCoolAfterDaysSinceLastAccessTimeGreaterThan':
          tierToCoolAfterDaysSinceLastAccessTimeGreaterThan,
      'tierToCoolAfterDaysSinceModificationGreaterThan':
          tierToCoolAfterDaysSinceModificationGreaterThan,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoTierToHotFromCoolEnabled: pulumi.decodeInput(
        map['autoTierToHotFromCoolEnabled'],
        pulumi.decodeBool,
      ),
      deleteAfterDaysSinceCreationGreaterThan: pulumi.decodeInput(
        map['deleteAfterDaysSinceCreationGreaterThan'],
        pulumi.decodeInt,
      ),
      deleteAfterDaysSinceLastAccessTimeGreaterThan: pulumi.decodeInput(
        map['deleteAfterDaysSinceLastAccessTimeGreaterThan'],
        pulumi.decodeInt,
      ),
      deleteAfterDaysSinceModificationGreaterThan: pulumi.decodeInput(
        map['deleteAfterDaysSinceModificationGreaterThan'],
        pulumi.decodeInt,
      ),
      tierToArchiveAfterDaysSinceCreationGreaterThan: pulumi.decodeInput(
        map['tierToArchiveAfterDaysSinceCreationGreaterThan'],
        pulumi.decodeInt,
      ),
      tierToArchiveAfterDaysSinceLastAccessTimeGreaterThan: pulumi.decodeInput(
        map['tierToArchiveAfterDaysSinceLastAccessTimeGreaterThan'],
        pulumi.decodeInt,
      ),
      tierToArchiveAfterDaysSinceLastTierChangeGreaterThan: pulumi.decodeInput(
        map['tierToArchiveAfterDaysSinceLastTierChangeGreaterThan'],
        pulumi.decodeInt,
      ),
      tierToArchiveAfterDaysSinceModificationGreaterThan: pulumi.decodeInput(
        map['tierToArchiveAfterDaysSinceModificationGreaterThan'],
        pulumi.decodeInt,
      ),
      tierToColdAfterDaysSinceCreationGreaterThan: pulumi.decodeInput(
        map['tierToColdAfterDaysSinceCreationGreaterThan'],
        pulumi.decodeInt,
      ),
      tierToColdAfterDaysSinceLastAccessTimeGreaterThan: pulumi.decodeInput(
        map['tierToColdAfterDaysSinceLastAccessTimeGreaterThan'],
        pulumi.decodeInt,
      ),
      tierToColdAfterDaysSinceModificationGreaterThan: pulumi.decodeInput(
        map['tierToColdAfterDaysSinceModificationGreaterThan'],
        pulumi.decodeInt,
      ),
      tierToCoolAfterDaysSinceCreationGreaterThan: pulumi.decodeInput(
        map['tierToCoolAfterDaysSinceCreationGreaterThan'],
        pulumi.decodeInt,
      ),
      tierToCoolAfterDaysSinceLastAccessTimeGreaterThan: pulumi.decodeInput(
        map['tierToCoolAfterDaysSinceLastAccessTimeGreaterThan'],
        pulumi.decodeInt,
      ),
      tierToCoolAfterDaysSinceModificationGreaterThan: pulumi.decodeInput(
        map['tierToCoolAfterDaysSinceModificationGreaterThan'],
        pulumi.decodeInt,
      ),
    );
  }
}
