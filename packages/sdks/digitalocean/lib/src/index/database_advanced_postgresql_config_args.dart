// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_database_advanced_postgresql_config_database_advanced_postgresql_config_args_doc}
/// The set of arguments for DatabaseAdvancedPostgresqlConfig.
/// {@endtemplate}
/// {@macro pulumi_index_database_advanced_postgresql_config_database_advanced_postgresql_config_args_doc}
class const DatabaseAdvancedPostgresqlConfigArgs({
  /// The ID of the target PostgreSQL Advanced Edition cluster.
  required final pulumi.Input<String> clusterId,

  /// A map of PostgreSQL GUC parameter names to their string values. Only parameters included in this map are managed by Terraform. Values use PostgreSQL GUC syntax (for example, `workMem` is specified in kilobytes unless a unit suffix is provided).
  final pulumi.Input<Map<String, String>?>? pgParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'pgParameters': ?pgParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      pgParameters: pulumi.decodeOptionalInput(
        map['pgParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
