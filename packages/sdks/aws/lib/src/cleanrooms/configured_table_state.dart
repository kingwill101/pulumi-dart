// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configured_table_table_reference.dart';

/// Input properties used for looking up and filtering ConfiguredTable resources.
class const ConfiguredTableState({
  /// The columns of the references table which will be included in the configured table.
  final pulumi.Input<List<String>?>? allowedColumns,

  /// The analysis method for the configured table. The only valid value is currently `DIRECT_QUERY`.
  final pulumi.Input<String?>? analysisMethod,

  /// The ARN of the configured table.
  final pulumi.Input<String?>? arn,

  /// The date and time the configured table was created.
  final pulumi.Input<String?>? createTime,

  /// A description for the configured table.
  final pulumi.Input<String?>? description,

  /// The name of the configured table.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A reference to the AWS Glue table which will be used to create the configured table.
  /// * `table_reference.database_name` - (Required - Forces new resource) - The name of the AWS Glue database which contains the table.
  /// * `table_reference.table_name` - (Required - Forces new resource) - The name of the AWS Glue table which will be used to create the configured table.
  final pulumi.Input<ConfiguredTableTableReference?>? tableReference,

  /// Key value pairs which tag the configured table.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The date and time the configured table was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedColumns': ?allowedColumns,
      'analysisMethod': ?analysisMethod,
      'arn': ?arn,
      'createTime': ?createTime,
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'tableReference':
          ?pulumi.Input.mapOptionalInputValue<
            ConfiguredTableTableReference,
            Map<String, dynamic>
          >(tableReference, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedColumns: pulumi.decodeOptionalInput(
        map['allowedColumns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      analysisMethod: pulumi.decodeOptionalInput(
        map['analysisMethod'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tableReference: pulumi.decodeOptionalObjectInput(
        map['tableReference'],
        ConfiguredTableTableReference.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
