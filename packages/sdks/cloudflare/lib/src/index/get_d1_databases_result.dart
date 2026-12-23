// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetD1DatabasesResult {
  /// Specifies the timestamp the resource was created as an ISO8601 string.
  final pulumi.Input<String> createdAt;
  /// The D1 database's size, in bytes.
  final pulumi.Input<double> fileSize;
  /// D1 database identifier (UUID).
  final pulumi.Input<String> id;
  /// Specify the location to restrict the D1 database to run and store data. If this option is present, the location hint is ignored.
  /// Available values: "eu", "fedramp", "us".
  final pulumi.Input<String> jurisdiction;
  /// D1 database name.
  final pulumi.Input<String> name;
  /// The number of tables in the D1 database. This count is no longer accurate and should not be relied upon.
  final pulumi.Input<double> numTables;
  /// Number of current index recommendations for the database. To list them, use
  /// `GET /accounts/{account_id}/d1/insights/recommendations?database_id={database_id}`.
  final pulumi.Input<int> recommendationCount;
  /// D1 database identifier (UUID).
  final pulumi.Input<String> uuid;
  final pulumi.Input<String> version;

  /// Creates a new [GetD1DatabasesResult].
  /// [createdAt] Specifies the timestamp the resource was created as an ISO8601 string.
  /// [fileSize] The D1 database's size, in bytes.
  /// [id] D1 database identifier (UUID).
  /// [jurisdiction] Specify the location to restrict the D1 database to run and store data. If this option is present, the location hint is ignored.
  /// [name] D1 database name.
  /// [numTables] The number of tables in the D1 database. This count is no longer accurate and should not be relied upon.
  /// [recommendationCount] Number of current index recommendations for the database. To list them, use
  /// [uuid] D1 database identifier (UUID).
  /// [version] Required.
  const GetD1DatabasesResult({
    required this.createdAt,
    required this.fileSize,
    required this.id,
    required this.jurisdiction,
    required this.name,
    required this.numTables,
    required this.recommendationCount,
    required this.uuid,
    required this.version,
  });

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

  factory GetD1DatabasesResult.fromMap(Map<String, dynamic> map) {
    return GetD1DatabasesResult(
      createdAt: pulumi.Input.fromValue(map['createdAt'] as String),
      fileSize: pulumi.Input.fromValue((map['fileSize'] as num).toDouble()),
      id: pulumi.Input.fromValue(map['id'] as String),
      jurisdiction: pulumi.Input.fromValue(map['jurisdiction'] as String),
      name: pulumi.Input.fromValue(map['name'] as String),
      numTables: pulumi.Input.fromValue((map['numTables'] as num).toDouble()),
      recommendationCount: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['recommendationCount'])),
      uuid: pulumi.Input.fromValue(map['uuid'] as String),
      version: pulumi.Input.fromValue(map['version'] as String),
    );
  }
}
