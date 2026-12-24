// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetD1DatabasesResult({
  /// Specifies the timestamp the resource was created as an ISO8601 string.
  required final pulumi.Input<String> createdAt,

  /// The D1 database's size, in bytes.
  required final pulumi.Input<double> fileSize,

  /// D1 database identifier (UUID).
  required final pulumi.Input<String> id,

  /// Specify the location to restrict the D1 database to run and store data. If this option is present, the location hint is ignored.
  /// Available values: "eu", "fedramp", "us".
  required final pulumi.Input<String> jurisdiction,

  /// D1 database name.
  required final pulumi.Input<String> name,

  /// The number of tables in the D1 database. This count is no longer accurate and should not be relied upon.
  required final pulumi.Input<double> numTables,

  /// Number of current index recommendations for the database. To list them, use
  /// `GET /accounts/{account_id}/d1/insights/recommendations?database_id={database_id}`.
  required final pulumi.Input<int> recommendationCount,

  /// D1 database identifier (UUID).
  required final pulumi.Input<String> uuid,
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'fileSize': fileSize,
      'id': id,
      'jurisdiction': jurisdiction,
      'name': name,
      'numTables': numTables,
      'recommendationCount': recommendationCount,
      'uuid': uuid,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      fileSize: pulumi.decodeInput(map['fileSize'], pulumi.decodeNumber),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      jurisdiction: pulumi.decodeInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      numTables: pulumi.decodeInput(map['numTables'], pulumi.decodeNumber),
      recommendationCount: pulumi.decodeInput(
        map['recommendationCount'],
        pulumi.decodeInt,
      ),
      uuid: pulumi.decodeInput(map['uuid'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
