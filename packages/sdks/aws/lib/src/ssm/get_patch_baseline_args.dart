// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ssm_get_patch_baseline_get_patch_baseline_args_doc}
/// Arguments for getPatchBaseline.
/// {@endtemplate}
/// {@macro pulumi_ssm_get_patch_baseline_get_patch_baseline_args_doc}
class const GetPatchBaselineArgs({
  /// Filters the results against the baselines defaultBaseline field.
  final pulumi.Input<bool?>? defaultBaseline,

  /// Filter results by the baseline name prefix.
  final pulumi.Input<String?>? namePrefix,

  /// Specified OS for the baseline. Valid values: `AMAZON_LINUX`, `AMAZON_LINUX_2`, `UBUNTU`, `REDHAT_ENTERPRISE_LINUX`, `SUSE`, `CENTOS`, `ORACLE_LINUX`, `DEBIAN`, `MACOS`, `RASPBIAN` and `ROCKY_LINUX`.
  final pulumi.Input<String?>? operatingSystem,

  /// Owner of the baseline. Valid values: `All`, `AWS`, `Self` (the current account).
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> owner,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultBaseline': ?defaultBaseline,
      'namePrefix': ?namePrefix,
      'operatingSystem': ?operatingSystem,
      'owner': owner,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultBaseline: pulumi.decodeOptionalInput(
        map['defaultBaseline'],
        pulumi.decodeBool,
      ),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      operatingSystem: pulumi.decodeOptionalInput(
        map['operatingSystem'],
        pulumi.decodeString,
      ),
      owner: pulumi.decodeInput(map['owner'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
