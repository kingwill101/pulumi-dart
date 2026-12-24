// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies anti affinity group config for the VMware user cluster.
class const VmwareAAGConfigResponse({
  /// Spread nodes across at least three physical hosts (requires at least three hosts). Enabled by default.
  required final pulumi.Input<bool> aagConfigDisabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'aagConfigDisabled': aagConfigDisabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aagConfigDisabled: pulumi.decodeInput(
        map['aagConfigDisabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
