// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'date_after_creation.dart';

/// Management policy action for blob version.
class const ManagementPolicyVersion({
  /// The function to delete the blob version
  final pulumi.Input<DateAfterCreation?>? delete,

  /// The function to tier blob version to archive storage.
  final pulumi.Input<DateAfterCreation?>? tierToArchive,

  /// The function to tier blobs to cold storage.
  final pulumi.Input<DateAfterCreation?>? tierToCold,

  /// The function to tier blob version to cool storage.
  final pulumi.Input<DateAfterCreation?>? tierToCool,

  /// The function to tier blobs to hot storage. This action can only be used with Premium Block Blob Storage Accounts
  final pulumi.Input<DateAfterCreation?>? tierToHot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delete':
          ?pulumi.Input.mapOptionalInputValue<
            DateAfterCreation,
            Map<String, dynamic>
          >(delete, (value) => value.toMap()),
      'tierToArchive':
          ?pulumi.Input.mapOptionalInputValue<
            DateAfterCreation,
            Map<String, dynamic>
          >(tierToArchive, (value) => value.toMap()),
      'tierToCold':
          ?pulumi.Input.mapOptionalInputValue<
            DateAfterCreation,
            Map<String, dynamic>
          >(tierToCold, (value) => value.toMap()),
      'tierToCool':
          ?pulumi.Input.mapOptionalInputValue<
            DateAfterCreation,
            Map<String, dynamic>
          >(tierToCool, (value) => value.toMap()),
      'tierToHot':
          ?pulumi.Input.mapOptionalInputValue<
            DateAfterCreation,
            Map<String, dynamic>
          >(tierToHot, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delete: pulumi.decodeOptionalObjectInput(
        map['delete'],
        DateAfterCreation.fromMap,
      ),
      tierToArchive: pulumi.decodeOptionalObjectInput(
        map['tierToArchive'],
        DateAfterCreation.fromMap,
      ),
      tierToCold: pulumi.decodeOptionalObjectInput(
        map['tierToCold'],
        DateAfterCreation.fromMap,
      ),
      tierToCool: pulumi.decodeOptionalObjectInput(
        map['tierToCool'],
        DateAfterCreation.fromMap,
      ),
      tierToHot: pulumi.decodeOptionalObjectInput(
        map['tierToHot'],
        DateAfterCreation.fromMap,
      ),
    );
  }
}
