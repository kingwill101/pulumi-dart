// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_v2_get_exclusion_args_doc}
/// Arguments for getExclusion.
/// {@endtemplate}
/// {@macro pulumi_logging_v2_get_exclusion_args_doc}
class const GetExclusionArgs({
  required final pulumi.Input<String> exclusionId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exclusionId': exclusionId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusionId: pulumi.decodeInput(map['exclusionId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
