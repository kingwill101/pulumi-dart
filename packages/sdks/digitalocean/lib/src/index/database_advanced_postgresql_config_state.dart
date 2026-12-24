// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DatabaseAdvancedPostgresqlConfig resources.
class const DatabaseAdvancedPostgresqlConfigState({
  /// The ID of the target PostgreSQL Advanced Edition cluster.
  final pulumi.Input<String?>? clusterId,

  /// A map of PostgreSQL GUC parameter names to their string values. Only parameters included in this map are managed by Terraform. Values use PostgreSQL GUC syntax (for example, `workMem` is specified in kilobytes unless a unit suffix is provided).
  final pulumi.Input<Map<String, String>?>? pgParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': ?clusterId,
      'pgParameters': ?pgParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      pgParameters: pulumi.decodeOptionalInput(
        map['pgParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
