// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies anti affinity group config for the VMware user cluster.
class const VmwareAAGConfig({
  /// Spread nodes across at least three physical hosts (requires at least three hosts). Enabled by default.
  final pulumi.Input<bool?>? aagConfigDisabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'aagConfigDisabled': ?aagConfigDisabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aagConfigDisabled: pulumi.decodeOptionalInput(
        map['aagConfigDisabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
