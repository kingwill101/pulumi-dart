// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_lf_tag_database.dart';
import 'resource_lf_tag_lf_tag.dart';
import 'resource_lf_tag_table.dart';
import 'resource_lf_tag_table_with_columns.dart';
import 'resource_lf_tag_timeouts.dart';

/// {@template pulumi_lakeformation_resource_lf_tag_resource_lf_tag_args_doc}
/// The set of arguments for ResourceLfTag.
/// {@endtemplate}
/// {@macro pulumi_lakeformation_resource_lf_tag_resource_lf_tag_args_doc}
class const ResourceLfTagArgs({
  /// Identifier for the Data Catalog. By default, the account ID. The Data Catalog is the persistent metadata store. It contains database definitions, table definitions, and other control information to manage your Lake Formation environment.
  final pulumi.Input<String?>? catalogId,

  /// Configuration block for a database resource. See Database for more details.
  final pulumi.Input<ResourceLfTagDatabase?>? database,

  /// Set of LF-tags to attach to the resource. See LF Tag for more details.
  ///
  /// Exactly one of the following is required:
  required final pulumi.Input<ResourceLfTagLfTag> lfTag,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for a table resource. See Table for more details.
  final pulumi.Input<ResourceLfTagTable?>? table,

  /// Configuration block for a table with columns resource. See Table With Columns for more details.
  ///
  /// The following arguments are optional:
  final pulumi.Input<ResourceLfTagTableWithColumns?>? tableWithColumns,
  final pulumi.Input<ResourceLfTagTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'database':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceLfTagDatabase,
            Map<String, dynamic>
          >(database, (value) => value.toMap()),
      'lfTag':
          pulumi.Input.mapInputValue<ResourceLfTagLfTag, Map<String, dynamic>>(
            lfTag,
            (value) => value.toMap(),
          ),
      'region': ?region,
      'table':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceLfTagTable,
            Map<String, dynamic>
          >(table, (value) => value.toMap()),
      'tableWithColumns':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceLfTagTableWithColumns,
            Map<String, dynamic>
          >(tableWithColumns, (value) => value.toMap()),
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceLfTagTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      database: pulumi.decodeOptionalObjectInput(
        map['database'],
        ResourceLfTagDatabase.fromMap,
      ),
      lfTag: pulumi.decodeObjectInput(map['lfTag'], ResourceLfTagLfTag.fromMap),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      table: pulumi.decodeOptionalObjectInput(
        map['table'],
        ResourceLfTagTable.fromMap,
      ),
      tableWithColumns: pulumi.decodeOptionalObjectInput(
        map['tableWithColumns'],
        ResourceLfTagTableWithColumns.fromMap,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ResourceLfTagTimeouts.fromMap,
      ),
    );
  }
}
