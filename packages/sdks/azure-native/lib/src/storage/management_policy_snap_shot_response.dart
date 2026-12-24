// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'date_after_creation_response.dart';

/// Management policy action for snapshot.
class const ManagementPolicySnapShotResponse({
  /// The function to delete the blob snapshot
  final pulumi.Input<DateAfterCreationResponse?>? delete,

  /// The function to tier blob snapshot to archive storage.
  final pulumi.Input<DateAfterCreationResponse?>? tierToArchive,

  /// The function to tier blobs to cold storage.
  final pulumi.Input<DateAfterCreationResponse?>? tierToCold,

  /// The function to tier blob snapshot to cool storage.
  final pulumi.Input<DateAfterCreationResponse?>? tierToCool,

  /// The function to tier blobs to hot storage. This action can only be used with Premium Block Blob Storage Accounts
  final pulumi.Input<DateAfterCreationResponse?>? tierToHot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delete':
          ?pulumi.Input.mapOptionalInputValue<
            DateAfterCreationResponse,
            Map<String, dynamic>
          >(delete, (value) => value.toMap()),
      'tierToArchive':
          ?pulumi.Input.mapOptionalInputValue<
            DateAfterCreationResponse,
            Map<String, dynamic>
          >(tierToArchive, (value) => value.toMap()),
      'tierToCold':
          ?pulumi.Input.mapOptionalInputValue<
            DateAfterCreationResponse,
            Map<String, dynamic>
          >(tierToCold, (value) => value.toMap()),
      'tierToCool':
          ?pulumi.Input.mapOptionalInputValue<
            DateAfterCreationResponse,
            Map<String, dynamic>
          >(tierToCool, (value) => value.toMap()),
      'tierToHot':
          ?pulumi.Input.mapOptionalInputValue<
            DateAfterCreationResponse,
            Map<String, dynamic>
          >(tierToHot, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delete: pulumi.decodeOptionalObjectInput(
        map['delete'],
        DateAfterCreationResponse.fromMap,
      ),
      tierToArchive: pulumi.decodeOptionalObjectInput(
        map['tierToArchive'],
        DateAfterCreationResponse.fromMap,
      ),
      tierToCold: pulumi.decodeOptionalObjectInput(
        map['tierToCold'],
        DateAfterCreationResponse.fromMap,
      ),
      tierToCool: pulumi.decodeOptionalObjectInput(
        map['tierToCool'],
        DateAfterCreationResponse.fromMap,
      ),
      tierToHot: pulumi.decodeOptionalObjectInput(
        map['tierToHot'],
        DateAfterCreationResponse.fromMap,
      ),
    );
  }
}
