// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configured_table_table_reference.dart';

/// {@template pulumi_cleanrooms_configured_table_configured_table_args_doc}
/// The set of arguments for ConfiguredTable.
/// {@endtemplate}
/// {@macro pulumi_cleanrooms_configured_table_configured_table_args_doc}
class const ConfiguredTableArgs({
  /// The columns of the references table which will be included in the configured table.
  required final pulumi.Input<List<String>> allowedColumns,

  /// The analysis method for the configured table. The only valid value is currently `DIRECT_QUERY`.
  required final pulumi.Input<String> analysisMethod,

  /// A description for the configured table.
  final pulumi.Input<String?>? description,

  /// The name of the configured table.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A reference to the AWS Glue table which will be used to create the configured table.
  /// * `table_reference.database_name` - (Required - Forces new resource) - The name of the AWS Glue database which contains the table.
  /// * `table_reference.table_name` - (Required - Forces new resource) - The name of the AWS Glue table which will be used to create the configured table.
  required final pulumi.Input<ConfiguredTableTableReference> tableReference,

  /// Key value pairs which tag the configured table.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedColumns': allowedColumns,
      'analysisMethod': analysisMethod,
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'tableReference':
          pulumi.Input.mapInputValue<
            ConfiguredTableTableReference,
            Map<String, dynamic>
          >(tableReference, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedColumns: pulumi.decodeInput(
        map['allowedColumns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      analysisMethod: pulumi.decodeInput(
        map['analysisMethod'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tableReference: pulumi.decodeObjectInput(
        map['tableReference'],
        ConfiguredTableTableReference.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
