// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema_policy.dart';

/// {@template pulumi_index_schema_schema_args_doc}
/// The set of arguments for Schema.
/// {@endtemplate}
/// {@macro pulumi_index_schema_schema_args_doc}
class const SchemaArgs({
  /// The DATABASE in which where this schema will be created. (Default: The database used by your `provider` configuration)
  final pulumi.Input<String?>? database,

  /// When true, will also drop all the objects that are contained in the schema. (Default: false)
  final pulumi.Input<bool?>? dropCascade,

  /// When true, use the existing schema if it exists. (Default: true)
  final pulumi.Input<bool?>? ifNotExists,

  /// The name of the schema. Must be unique in the PostgreSQL
  /// database instance where it is configured.
  final pulumi.Input<String?>? name,

  /// The ROLE who owns the schema.
  final pulumi.Input<String?>? owner,

  /// Can be specified multiple times for each policy.  Each
  /// policy block supports fields documented below.
  final pulumi.Input<List<SchemaPolicy>?>? policies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': ?database,
      'dropCascade': ?dropCascade,
      'ifNotExists': ?ifNotExists,
      'name': ?name,
      'owner': ?owner,
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
            List<SchemaPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<SchemaPolicy, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      dropCascade: pulumi.decodeOptionalInput(
        map['dropCascade'],
        pulumi.decodeBool,
      ),
      ifNotExists: pulumi.decodeOptionalInput(
        map['ifNotExists'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(value, SchemaPolicy.fromMap),
      ),
    );
  }
}
