// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getStorageBoxType.
class const GetStorageBoxTypeResult({
  /// Maximum number of snapshots created automatically by a snapshot plan.
  final int? automaticSnapshotLimit,

  /// Date of the Storage Box Type deprecation announcement.
  final String? deprecationAnnounced,

  /// Description of the Storage Box Type.
  final String? description,

  /// ID of the Storage Box Type.
  final int? id,

  /// Whether the Storage Box Type is deprecated.
  final bool? isDeprecated,

  /// Name of the Storage Box Type.
  final String? name,

  /// Available storage in bytes.
  final int? size,

  /// Maximum number of allowed manual snapshots.
  final int? snapshotLimit,

  /// Maximum number of subaccounts.
  final int? subaccountsLimit,

  /// Date of the Storage Box Type removal. After this date, the Storage Box Type cannot be used anymore.
  final String? unavailableAfter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticSnapshotLimit': ?automaticSnapshotLimit,
      'deprecationAnnounced': ?deprecationAnnounced,
      'description': ?description,
      'id': ?id,
      'isDeprecated': ?isDeprecated,
      'name': ?name,
      'size': ?size,
      'snapshotLimit': ?snapshotLimit,
      'subaccountsLimit': ?subaccountsLimit,
      'unavailableAfter': ?unavailableAfter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticSnapshotLimit: pulumi.decodeOptional(
        map['automaticSnapshotLimit'],
        pulumi.decodeInt,
      ),
      deprecationAnnounced: pulumi.decodeOptional(
        map['deprecationAnnounced'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      isDeprecated: pulumi.decodeOptional(
        map['isDeprecated'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeInt),
      snapshotLimit: pulumi.decodeOptional(
        map['snapshotLimit'],
        pulumi.decodeInt,
      ),
      subaccountsLimit: pulumi.decodeOptional(
        map['subaccountsLimit'],
        pulumi.decodeInt,
      ),
      unavailableAfter: pulumi.decodeOptional(
        map['unavailableAfter'],
        pulumi.decodeString,
      ),
    );
  }
}
