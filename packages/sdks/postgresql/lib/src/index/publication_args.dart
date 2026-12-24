// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_publication_publication_args_doc}
/// The set of arguments for Publication.
/// {@endtemplate}
/// {@macro pulumi_index_publication_publication_args_doc}
class const PublicationArgs({
  /// Should be ALL TABLES added to the publication. Defaults to 'false'
  final pulumi.Input<bool?>? allTables,

  /// Which database to create the publication on. Defaults to provider database.
  final pulumi.Input<String?>? database,

  /// Should all subsequent resources of the publication be dropped. Defaults to 'false'
  final pulumi.Input<bool?>? dropCascade,

  /// The name of the publication.
  final pulumi.Input<String?>? name,

  /// Who owns the publication. Defaults to provider user.
  final pulumi.Input<String?>? owner,

  /// Which 'publish' options should be turned on. Default to 'insert','update','delete'
  final pulumi.Input<List<String>?>? publishParams,

  /// Should be option 'publish_via_partition_root' be turned on. Default to 'false'
  final pulumi.Input<bool?>? publishViaPartitionRootParam,

  /// Which tables add to the publication. By defaults no tables added. Format of table is `&lt;schema_name&gt;.&lt;table_name&gt;`. If `&lt;schema_name&gt;` is not specified - default database schema will be used.  Table string must be listed in alphabetical order.
  final pulumi.Input<List<String>?>? tables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allTables': ?allTables,
      'database': ?database,
      'dropCascade': ?dropCascade,
      'name': ?name,
      'owner': ?owner,
      'publishParams': ?publishParams,
      'publishViaPartitionRootParam': ?publishViaPartitionRootParam,
      'tables': ?tables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allTables: pulumi.decodeOptionalInput(
        map['allTables'],
        pulumi.decodeBool,
      ),
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      dropCascade: pulumi.decodeOptionalInput(
        map['dropCascade'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      publishParams: pulumi.decodeOptionalInput(
        map['publishParams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publishViaPartitionRootParam: pulumi.decodeOptionalInput(
        map['publishViaPartitionRootParam'],
        pulumi.decodeBool,
      ),
      tables: pulumi.decodeOptionalInput(
        map['tables'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
