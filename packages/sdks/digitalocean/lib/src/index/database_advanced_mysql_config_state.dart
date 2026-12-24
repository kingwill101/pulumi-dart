// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DatabaseAdvancedMysqlConfig resources.
class const DatabaseAdvancedMysqlConfigState({
  /// The ID of the target MySQL Advanced Edition cluster.
  final pulumi.Input<String?>? clusterId,

  /// A map of MySQL system variable names to their string values. Only parameters included in this map are managed by Terraform.
  final pulumi.Input<Map<String, String>?>? mysqlParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': ?clusterId,
      'mysqlParameters': ?mysqlParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      mysqlParameters: pulumi.decodeOptionalInput(
        map['mysqlParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
