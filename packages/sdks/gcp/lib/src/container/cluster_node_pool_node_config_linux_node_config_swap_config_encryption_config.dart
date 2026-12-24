// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigEncryptionConfig({
  /// If true, swap space will not be encrypted. Defaults to false (encrypted).
  final pulumi.Input<bool?>? disabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disabled': ?disabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
    );
  }
}
