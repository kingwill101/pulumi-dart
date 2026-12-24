// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_content_buffer_response_compute_v1.dart';

/// Initial State for shielded instance, these are public keys which are safe to store in public
class const InitialStateConfigResponseComputeV1({
  /// The Key Database (db).
  required final pulumi.Input<List<FileContentBufferResponseComputeV1>> dbs,

  /// The forbidden key database (dbx).
  required final pulumi.Input<List<FileContentBufferResponseComputeV1>> dbxs,

  /// The Key Exchange Key (KEK).
  required final pulumi.Input<List<FileContentBufferResponseComputeV1>> keks,

  /// The Platform Key (PK).
  required final pulumi.Input<FileContentBufferResponseComputeV1> pk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbs':
          pulumi.Input.mapInputValue<
            List<FileContentBufferResponseComputeV1>,
            List<Map<String, dynamic>>
          >(
            dbs,
            (value) =>
                pulumi.Input.encodeList<
                  FileContentBufferResponseComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dbxs':
          pulumi.Input.mapInputValue<
            List<FileContentBufferResponseComputeV1>,
            List<Map<String, dynamic>>
          >(
            dbxs,
            (value) =>
                pulumi.Input.encodeList<
                  FileContentBufferResponseComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keks':
          pulumi.Input.mapInputValue<
            List<FileContentBufferResponseComputeV1>,
            List<Map<String, dynamic>>
          >(
            keks,
            (value) =>
                pulumi.Input.encodeList<
                  FileContentBufferResponseComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pk':
          pulumi.Input.mapInputValue<
            FileContentBufferResponseComputeV1,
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
          FileContentBufferResponseComputeV1.fromMap,
        ),
      ),
      dbxs: pulumi.decodeInput(
        map['dbxs'],
        (value) => pulumi.decodeObjectList(
          value,
          FileContentBufferResponseComputeV1.fromMap,
        ),
      ),
      keks: pulumi.decodeInput(
        map['keks'],
        (value) => pulumi.decodeObjectList(
          value,
          FileContentBufferResponseComputeV1.fromMap,
        ),
      ),
      pk: pulumi.decodeObjectInput(
        map['pk'],
        FileContentBufferResponseComputeV1.fromMap,
      ),
    );
  }
}
