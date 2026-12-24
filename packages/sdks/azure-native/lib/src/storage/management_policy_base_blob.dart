// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'date_after_modification.dart';

/// Management policy action for base blob.
class const ManagementPolicyBaseBlob({
  /// The function to delete the blob
  final pulumi.Input<DateAfterModification?>? delete,

  /// This property enables auto tiering of a blob from cool to hot on a blob access. This property requires tierToCool.daysAfterLastAccessTimeGreaterThan.
  final pulumi.Input<bool?>? enableAutoTierToHotFromCool,

  /// The function to tier blobs to archive storage.
  final pulumi.Input<DateAfterModification?>? tierToArchive,

  /// The function to tier blobs to cold storage.
  final pulumi.Input<DateAfterModification?>? tierToCold,

  /// The function to tier blobs to cool storage.
  final pulumi.Input<DateAfterModification?>? tierToCool,

  /// The function to tier blobs to hot storage. This action can only be used with Premium Block Blob Storage Accounts
  final pulumi.Input<DateAfterModification?>? tierToHot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delete':
          ?pulumi.Input.mapOptionalInputValue<
            DateAfterModification,
            Map<String, dynamic>
          >(delete, (value) => value.toMap()),
      'enableAutoTierToHotFromCool': ?enableAutoTierToHotFromCool,
      'tierToArchive':
          ?pulumi.Input.mapOptionalInputValue<
            DateAfterModification,
            Map<String, dynamic>
          >(tierToArchive, (value) => value.toMap()),
      'tierToCold':
          ?pulumi.Input.mapOptionalInputValue<
            DateAfterModification,
            Map<String, dynamic>
          >(tierToCold, (value) => value.toMap()),
      'tierToCool':
          ?pulumi.Input.mapOptionalInputValue<
            DateAfterModification,
            Map<String, dynamic>
          >(tierToCool, (value) => value.toMap()),
      'tierToHot':
          ?pulumi.Input.mapOptionalInputValue<
            DateAfterModification,
            Map<String, dynamic>
          >(tierToHot, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delete: pulumi.decodeOptionalObjectInput(
        map['delete'],
        DateAfterModification.fromMap,
      ),
      enableAutoTierToHotFromCool: pulumi.decodeOptionalInput(
        map['enableAutoTierToHotFromCool'],
        pulumi.decodeBool,
      ),
      tierToArchive: pulumi.decodeOptionalObjectInput(
        map['tierToArchive'],
        DateAfterModification.fromMap,
      ),
      tierToCold: pulumi.decodeOptionalObjectInput(
        map['tierToCold'],
        DateAfterModification.fromMap,
      ),
      tierToCool: pulumi.decodeOptionalObjectInput(
        map['tierToCool'],
        DateAfterModification.fromMap,
      ),
      tierToHot: pulumi.decodeOptionalObjectInput(
        map['tierToHot'],
        DateAfterModification.fromMap,
      ),
    );
  }
}
