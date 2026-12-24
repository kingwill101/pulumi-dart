// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PatchDeploymentPatchConfigWindowsUpdate({
  /// Only apply updates of these windows update classifications. If empty, all updates are applied.
  /// Each value may be one of: `CRITICAL`, `SECURITY`, `DEFINITION`, `DRIVER`, `FEATURE_PACK`, `SERVICE_PACK`, `TOOL`, `UPDATE_ROLLUP`, `UPDATE`.
  final pulumi.Input<List<String>?>? classifications,

  /// List of KBs to exclude from update.
  final pulumi.Input<List<String>?>? excludes,

  /// An exclusive list of kbs to be updated. These are the only patches that will be updated.
  /// This field must not be used with other patch configurations.
  final pulumi.Input<List<String>?>? exclusivePatches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classifications': ?classifications,
      'excludes': ?excludes,
      'exclusivePatches': ?exclusivePatches,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classifications: pulumi.decodeOptionalInput(
        map['classifications'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludes: pulumi.decodeOptionalInput(
        map['excludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exclusivePatches: pulumi.decodeOptionalInput(
        map['exclusivePatches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
