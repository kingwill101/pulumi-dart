// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Windows patching is performed using the Windows Update Agent.
class const WindowsUpdateSettingsResponseOsconfigV1beta({
  /// Only apply updates of these windows update classifications. If empty, all updates are applied.
  required final pulumi.Input<List<String>> classifications,

  /// List of KBs to exclude from update.
  required final pulumi.Input<List<String>> excludes,

  /// An exclusive list of kbs to be updated. These are the only patches that will be updated. This field must not be used with other patch configurations.
  required final pulumi.Input<List<String>> exclusivePatches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classifications': classifications,
      'excludes': excludes,
      'exclusivePatches': exclusivePatches,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classifications: pulumi.decodeInput(
        map['classifications'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludes: pulumi.decodeInput(
        map['excludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exclusivePatches: pulumi.decodeInput(
        map['exclusivePatches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
