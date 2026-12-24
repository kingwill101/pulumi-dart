// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Reference to an existing log group.
class const ExistingLogGroup({
  /// Arn of the log group. Only one of [arn] or [name] can be specified.
  final pulumi.Input<String?>? arn,

  /// Name of the log group. Only one of [arn] or [name] can be specified.
  final pulumi.Input<String?>? name,

  /// Region of the log group. If not specified, the provider region will be used.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': ?arn, 'name': ?name, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
