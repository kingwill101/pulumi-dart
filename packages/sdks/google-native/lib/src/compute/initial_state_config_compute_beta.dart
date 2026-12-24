// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_content_buffer_compute_beta.dart';

/// Initial State for shielded instance, these are public keys which are safe to store in public
class const InitialStateConfigComputeBeta({
  /// The Key Database (db).
  final pulumi.Input<List<FileContentBufferComputeBeta>?>? dbs,

  /// The forbidden key database (dbx).
  final pulumi.Input<List<FileContentBufferComputeBeta>?>? dbxs,

  /// The Key Exchange Key (KEK).
  final pulumi.Input<List<FileContentBufferComputeBeta>?>? keks,

  /// The Platform Key (PK).
  final pulumi.Input<FileContentBufferComputeBeta?>? pk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbs':
          ?pulumi.Input.mapOptionalInputValue<
            List<FileContentBufferComputeBeta>,
            List<Map<String, dynamic>>
          >(
            dbs,
            (value) =>
                pulumi.Input.encodeList<
                  FileContentBufferComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dbxs':
          ?pulumi.Input.mapOptionalInputValue<
            List<FileContentBufferComputeBeta>,
            List<Map<String, dynamic>>
          >(
            dbxs,
            (value) =>
                pulumi.Input.encodeList<
                  FileContentBufferComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keks':
          ?pulumi.Input.mapOptionalInputValue<
            List<FileContentBufferComputeBeta>,
            List<Map<String, dynamic>>
          >(
            keks,
            (value) =>
                pulumi.Input.encodeList<
                  FileContentBufferComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pk':
          ?pulumi.Input.mapOptionalInputValue<
            FileContentBufferComputeBeta,
            Map<String, dynamic>
          >(pk, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbs: pulumi.decodeOptionalInput(
        map['dbs'],
        (value) => pulumi.decodeObjectList(
          value,
          FileContentBufferComputeBeta.fromMap,
        ),
      ),
      dbxs: pulumi.decodeOptionalInput(
        map['dbxs'],
        (value) => pulumi.decodeObjectList(
          value,
          FileContentBufferComputeBeta.fromMap,
        ),
      ),
      keks: pulumi.decodeOptionalInput(
        map['keks'],
        (value) => pulumi.decodeObjectList(
          value,
          FileContentBufferComputeBeta.fromMap,
        ),
      ),
      pk: pulumi.decodeOptionalObjectInput(
        map['pk'],
        FileContentBufferComputeBeta.fromMap,
      ),
    );
  }
}
