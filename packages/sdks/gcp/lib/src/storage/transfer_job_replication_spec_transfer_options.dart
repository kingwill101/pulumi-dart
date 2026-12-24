// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'transfer_job_replication_spec_transfer_options_metadata_options.dart';

class const TransferJobReplicationSpecTransferOptions({
  /// Whether objects should be deleted from the source after they are transferred to the sink. Note that this option and `deleteObjectsUniqueInSink` are mutually exclusive.
  final pulumi.Input<bool?>? deleteObjectsFromSourceAfterTransfer,

  /// Whether objects that exist only in the sink should be deleted. Note that this option and
  /// `deleteObjectsFromSourceAfterTransfer` are mutually exclusive.
  final pulumi.Input<bool?>? deleteObjectsUniqueInSink,

  /// Specifies the metadata options for running a transfer. Structure documented below.
  final pulumi.Input<TransferJobReplicationSpecTransferOptionsMetadataOptions?>?
  metadataOptions,

  /// Whether overwriting objects that already exist in the sink is allowed.
  final pulumi.Input<bool?>? overwriteObjectsAlreadyExistingInSink,

  /// When to overwrite objects that already exist in the sink. If not set, overwrite behavior is determined by `overwriteObjectsAlreadyExistingInSink`. Possible values: ALWAYS, DIFFERENT, NEVER.
  final pulumi.Input<String?>? overwriteWhen,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteObjectsFromSourceAfterTransfer':
          ?deleteObjectsFromSourceAfterTransfer,
      'deleteObjectsUniqueInSink': ?deleteObjectsUniqueInSink,
      'metadataOptions':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobReplicationSpecTransferOptionsMetadataOptions,
            Map<String, dynamic>
          >(metadataOptions, (value) => value.toMap()),
      'overwriteObjectsAlreadyExistingInSink':
          ?overwriteObjectsAlreadyExistingInSink,
      'overwriteWhen': ?overwriteWhen,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteObjectsFromSourceAfterTransfer: pulumi.decodeOptionalInput(
        map['deleteObjectsFromSourceAfterTransfer'],
        pulumi.decodeBool,
      ),
      deleteObjectsUniqueInSink: pulumi.decodeOptionalInput(
        map['deleteObjectsUniqueInSink'],
        pulumi.decodeBool,
      ),
      metadataOptions: pulumi.decodeOptionalObjectInput(
        map['metadataOptions'],
        TransferJobReplicationSpecTransferOptionsMetadataOptions.fromMap,
      ),
      overwriteObjectsAlreadyExistingInSink: pulumi.decodeOptionalInput(
        map['overwriteObjectsAlreadyExistingInSink'],
        pulumi.decodeBool,
      ),
      overwriteWhen: pulumi.decodeOptionalInput(
        map['overwriteWhen'],
        pulumi.decodeString,
      ),
    );
  }
}
