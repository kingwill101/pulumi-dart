// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_content_buffer_response_compute_beta.dart';

/// Initial State for shielded instance, these are public keys which are safe to store in public
class const InitialStateConfigResponseComputeBeta({
  /// The Key Database (db).
  required final pulumi.Input<List<FileContentBufferResponseComputeBeta>> dbs,

  /// The forbidden key database (dbx).
  required final pulumi.Input<List<FileContentBufferResponseComputeBeta>> dbxs,

  /// The Key Exchange Key (KEK).
  required final pulumi.Input<List<FileContentBufferResponseComputeBeta>> keks,

  /// The Platform Key (PK).
  required final pulumi.Input<FileContentBufferResponseComputeBeta> pk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbs':
          pulumi.Input.mapInputValue<
            List<FileContentBufferResponseComputeBeta>,
            List<Map<String, dynamic>>
          >(
            dbs,
            (value) =>
                pulumi.Input.encodeList<
                  FileContentBufferResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dbxs':
          pulumi.Input.mapInputValue<
            List<FileContentBufferResponseComputeBeta>,
            List<Map<String, dynamic>>
          >(
            dbxs,
            (value) =>
                pulumi.Input.encodeList<
                  FileContentBufferResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keks':
          pulumi.Input.mapInputValue<
            List<FileContentBufferResponseComputeBeta>,
            List<Map<String, dynamic>>
          >(
            keks,
            (value) =>
                pulumi.Input.encodeList<
                  FileContentBufferResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pk':
          pulumi.Input.mapInputValue<
            FileContentBufferResponseComputeBeta,
            Map<String, dynamic>
          >(pk, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbs: pulumi.decodeInput(
        map['dbs'],
        (value) => pulumi.decodeObjectList(
          value,
          FileContentBufferResponseComputeBeta.fromMap,
        ),
      ),
      dbxs: pulumi.decodeInput(
        map['dbxs'],
        (value) => pulumi.decodeObjectList(
          value,
          FileContentBufferResponseComputeBeta.fromMap,
        ),
      ),
      keks: pulumi.decodeInput(
        map['keks'],
        (value) => pulumi.decodeObjectList(
          value,
          FileContentBufferResponseComputeBeta.fromMap,
        ),
      ),
      pk: pulumi.decodeObjectInput(
        map['pk'],
        FileContentBufferResponseComputeBeta.fromMap,
      ),
    );
  }
}
