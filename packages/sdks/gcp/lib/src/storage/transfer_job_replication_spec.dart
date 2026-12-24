// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'transfer_job_replication_spec_gcs_data_sink.dart';
import 'transfer_job_replication_spec_gcs_data_source.dart';
import 'transfer_job_replication_spec_object_conditions.dart';
import 'transfer_job_replication_spec_transfer_options.dart';

class const TransferJobReplicationSpec({
  /// A Google Cloud Storage data sink. Structure documented below.
  final pulumi.Input<TransferJobReplicationSpecGcsDataSink?>? gcsDataSink,

  /// A Google Cloud Storage data source. Structure documented below.
  final pulumi.Input<TransferJobReplicationSpecGcsDataSource?>? gcsDataSource,

  /// Only objects that satisfy these object conditions are included in the set of data source and data sink objects. Object conditions based on objects' `lastModificationTime` do not exclude objects in a data sink. Structure documented below.
  final pulumi.Input<TransferJobReplicationSpecObjectConditions?>?
  objectConditions,

  /// Characteristics of how to treat files from datasource and sink during job. If the option `deleteObjectsUniqueInSink` is true, object conditions based on objects' `lastModificationTime` are ignored and do not exclude objects in a data source or a data sink. Structure documented below.
  final pulumi.Input<TransferJobReplicationSpecTransferOptions?>?
  transferOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcsDataSink':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobReplicationSpecGcsDataSink,
            Map<String, dynamic>
          >(gcsDataSink, (value) => value.toMap()),
      'gcsDataSource':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobReplicationSpecGcsDataSource,
            Map<String, dynamic>
          >(gcsDataSource, (value) => value.toMap()),
      'objectConditions':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobReplicationSpecObjectConditions,
            Map<String, dynamic>
          >(objectConditions, (value) => value.toMap()),
      'transferOptions':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobReplicationSpecTransferOptions,
            Map<String, dynamic>
          >(transferOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcsDataSink: pulumi.decodeOptionalObjectInput(
        map['gcsDataSink'],
        TransferJobReplicationSpecGcsDataSink.fromMap,
      ),
      gcsDataSource: pulumi.decodeOptionalObjectInput(
        map['gcsDataSource'],
        TransferJobReplicationSpecGcsDataSource.fromMap,
      ),
      objectConditions: pulumi.decodeOptionalObjectInput(
        map['objectConditions'],
        TransferJobReplicationSpecObjectConditions.fromMap,
      ),
      transferOptions: pulumi.decodeOptionalObjectInput(
        map['transferOptions'],
        TransferJobReplicationSpecTransferOptions.fromMap,
      ),
    );
  }
}
