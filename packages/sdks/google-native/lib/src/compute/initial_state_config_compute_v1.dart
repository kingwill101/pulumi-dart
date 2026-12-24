// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_content_buffer_compute_v1.dart';

/// Initial State for shielded instance, these are public keys which are safe to store in public
class const InitialStateConfigComputeV1({
  /// The Key Database (db).
  final pulumi.Input<List<FileContentBufferComputeV1>?>? dbs,

  /// The forbidden key database (dbx).
  final pulumi.Input<List<FileContentBufferComputeV1>?>? dbxs,

  /// The Key Exchange Key (KEK).
  final pulumi.Input<List<FileContentBufferComputeV1>?>? keks,

  /// The Platform Key (PK).
  final pulumi.Input<FileContentBufferComputeV1?>? pk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbs':
          ?pulumi.Input.mapOptionalInputValue<
            List<FileContentBufferComputeV1>,
            List<Map<String, dynamic>>
          >(
            dbs,
            (value) =>
                pulumi.Input.encodeList<
                  FileContentBufferComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dbxs':
          ?pulumi.Input.mapOptionalInputValue<
            List<FileContentBufferComputeV1>,
            List<Map<String, dynamic>>
          >(
            dbxs,
            (value) =>
                pulumi.Input.encodeList<
                  FileContentBufferComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keks':
          ?pulumi.Input.mapOptionalInputValue<
            List<FileContentBufferComputeV1>,
            List<Map<String, dynamic>>
          >(
            keks,
            (value) =>
                pulumi.Input.encodeList<
                  FileContentBufferComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pk':
          ?pulumi.Input.mapOptionalInputValue<
            FileContentBufferComputeV1,
            Map<String, dynamic>
          >(pk, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbs: pulumi.decodeOptionalInput(
        map['dbs'],
        (value) =>
            pulumi.decodeObjectList(value, FileContentBufferComputeV1.fromMap),
      ),
      dbxs: pulumi.decodeOptionalInput(
        map['dbxs'],
        (value) =>
            pulumi.decodeObjectList(value, FileContentBufferComputeV1.fromMap),
      ),
      keks: pulumi.decodeOptionalInput(
        map['keks'],
        (value) =>
            pulumi.decodeObjectList(value, FileContentBufferComputeV1.fromMap),
      ),
      pk: pulumi.decodeOptionalObjectInput(
        map['pk'],
        FileContentBufferComputeV1.fromMap,
      ),
    );
  }
}
