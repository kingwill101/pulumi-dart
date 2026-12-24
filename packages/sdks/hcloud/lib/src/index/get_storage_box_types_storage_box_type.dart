// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetStorageBoxTypesStorageBoxType({
  /// Maximum number of snapshots created automatically by a snapshot plan.
  required final pulumi.Input<int> automaticSnapshotLimit,

  /// Date of the Storage Box Type deprecation announcement.
  required final pulumi.Input<String> deprecationAnnounced,

  /// Description of the Storage Box Type.
  required final pulumi.Input<String> description,

  /// ID of the Storage Box Type.
  required final pulumi.Input<int> id,

  /// Whether the Storage Box Type is deprecated.
  required final pulumi.Input<bool> isDeprecated,

  /// Name of the Storage Box Type.
  required final pulumi.Input<String> name,

  /// Available storage in bytes.
  required final pulumi.Input<int> size,

  /// Maximum number of allowed manual snapshots.
  required final pulumi.Input<int> snapshotLimit,

  /// Maximum number of subaccounts.
  required final pulumi.Input<int> subaccountsLimit,

  /// Date of the Storage Box Type removal. After this date, the Storage Box Type cannot be used anymore.
  required final pulumi.Input<String> unavailableAfter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticSnapshotLimit': automaticSnapshotLimit,
      'deprecationAnnounced': deprecationAnnounced,
      'description': description,
      'id': id,
      'isDeprecated': isDeprecated,
      'name': name,
      'size': size,
      'snapshotLimit': snapshotLimit,
      'subaccountsLimit': subaccountsLimit,
      'unavailableAfter': unavailableAfter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticSnapshotLimit: pulumi.decodeInput(
        map['automaticSnapshotLimit'],
        pulumi.decodeInt,
      ),
      deprecationAnnounced: pulumi.decodeInput(
        map['deprecationAnnounced'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      isDeprecated: pulumi.decodeInput(map['isDeprecated'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
      snapshotLimit: pulumi.decodeInput(map['snapshotLimit'], pulumi.decodeInt),
      subaccountsLimit: pulumi.decodeInput(
        map['subaccountsLimit'],
        pulumi.decodeInt,
      ),
      unavailableAfter: pulumi.decodeInput(
        map['unavailableAfter'],
        pulumi.decodeString,
      ),
    );
  }
}
