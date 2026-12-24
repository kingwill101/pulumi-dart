// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountTablePropertiesMinuteMetrics({
  /// Indicates whether metrics should generate summary statistics for called API operations.
  final pulumi.Input<bool?>? includeApis,

  /// Specifies the number of days that logs will be retained.
  final pulumi.Input<int?>? retentionPolicyDays,

  /// The version of storage analytics to configure.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeApis': ?includeApis,
      'retentionPolicyDays': ?retentionPolicyDays,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeApis: pulumi.decodeOptionalInput(
        map['includeApis'],
        pulumi.decodeBool,
      ),
      retentionPolicyDays: pulumi.decodeOptionalInput(
        map['retentionPolicyDays'],
        pulumi.decodeInt,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
