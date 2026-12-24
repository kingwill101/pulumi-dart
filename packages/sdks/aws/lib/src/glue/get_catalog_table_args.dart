// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_glue_get_catalog_table_get_catalog_table_args_doc}
/// Arguments for getCatalogTable.
/// {@endtemplate}
/// {@macro pulumi_glue_get_catalog_table_get_catalog_table_args_doc}
class const GetCatalogTableArgs({
  /// ID of the Glue Catalog and database where the table metadata resides. If omitted, this defaults to the current AWS Account ID.
  final pulumi.Input<String?>? catalogId,

  /// Name of the metadata database where the table metadata resides.
  required final pulumi.Input<String> databaseName,

  /// Name of the table.
  required final pulumi.Input<String> name,

  /// Time as of when to read the table contents. If not set, the most recent transaction commit time will be used. Cannot be specified along with `transactionId`. Specified in RFC 3339 format, e.g. `2006-01-02T15:04:05Z07:00`.
  final pulumi.Input<String?>? queryAsOfTime,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Transaction ID at which to read the table contents.
  final pulumi.Input<int?>? transactionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'databaseName': databaseName,
      'name': name,
      'queryAsOfTime': ?queryAsOfTime,
      'region': ?region,
      'transactionId': ?transactionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      queryAsOfTime: pulumi.decodeOptionalInput(
        map['queryAsOfTime'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      transactionId: pulumi.decodeOptionalInput(
        map['transactionId'],
        pulumi.decodeInt,
      ),
    );
  }
}
