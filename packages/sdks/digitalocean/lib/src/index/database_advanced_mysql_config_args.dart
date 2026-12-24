// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_database_advanced_mysql_config_database_advanced_mysql_config_args_doc}
/// The set of arguments for DatabaseAdvancedMysqlConfig.
/// {@endtemplate}
/// {@macro pulumi_index_database_advanced_mysql_config_database_advanced_mysql_config_args_doc}
class const DatabaseAdvancedMysqlConfigArgs({
  /// The ID of the target MySQL Advanced Edition cluster.
  required final pulumi.Input<String> clusterId,

  /// A map of MySQL system variable names to their string values. Only parameters included in this map are managed by Terraform.
  final pulumi.Input<Map<String, String>?>? mysqlParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'mysqlParameters': ?mysqlParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      mysqlParameters: pulumi.decodeOptionalInput(
        map['mysqlParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
