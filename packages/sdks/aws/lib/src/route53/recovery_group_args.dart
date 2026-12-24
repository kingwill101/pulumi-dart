// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_recovery_readiness_recovery_group_recovery_group_args_doc}
/// The set of arguments for RecoveryGroup.
/// {@endtemplate}
/// {@macro pulumi_route53_recovery_readiness_recovery_group_recovery_group_args_doc}
class const RecoveryGroupArgs({
  /// List of cell arns to add as nested fault domains within this recovery group
  final pulumi.Input<List<String>?>? cells,

  /// A unique name describing the recovery group.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> recoveryGroupName,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cells': ?cells,
      'recoveryGroupName': recoveryGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cells: pulumi.decodeOptionalInput(
        map['cells'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      recoveryGroupName: pulumi.decodeInput(
        map['recoveryGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
