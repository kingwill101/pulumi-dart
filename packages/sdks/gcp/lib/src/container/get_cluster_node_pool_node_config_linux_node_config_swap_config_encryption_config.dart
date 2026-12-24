// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigEncryptionConfig({
  /// If true, swap space will not be encrypted. Defaults to false (encrypted).
  required final pulumi.Input<bool> disabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disabled': disabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeInput(map['disabled'], pulumi.decodeBool),
    );
  }
}
