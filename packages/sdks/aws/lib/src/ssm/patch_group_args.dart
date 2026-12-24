// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ssm_patch_group_patch_group_args_doc}
/// The set of arguments for PatchGroup.
/// {@endtemplate}
/// {@macro pulumi_ssm_patch_group_patch_group_args_doc}
class const PatchGroupArgs({
  /// The ID of the patch baseline to register the patch group with.
  required final pulumi.Input<String> baselineId,

  /// The name of the patch group that should be registered with the patch baseline.
  required final pulumi.Input<String> patchGroup,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baselineId': baselineId,
      'patchGroup': patchGroup,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baselineId: pulumi.decodeInput(map['baselineId'], pulumi.decodeString),
      patchGroup: pulumi.decodeInput(map['patchGroup'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
