// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironmentFilesystemConfigurationSessionStorage({
  /// Mount path for the session storage filesystem inside the agent runtime. Must be under `/mnt` with exactly one subdirectory level (for example, `/mnt/data`).
  required final pulumi.Input<String> mountPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mountPath': mountPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountPath: pulumi.decodeInput(map['mountPath'], pulumi.decodeString),
    );
  }
}
