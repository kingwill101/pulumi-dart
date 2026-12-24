// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolNodeConfigLinuxNodeConfigAccurateTimeConfig({
  /// Whether to enable accurate time synchronization with PTP-KVM.
  required final pulumi.Input<bool> enablePtpKvmTimeSync,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enablePtpKvmTimeSync': enablePtpKvmTimeSync};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enablePtpKvmTimeSync: pulumi.decodeInput(
        map['enablePtpKvmTimeSync'],
        pulumi.decodeBool,
      ),
    );
  }
}
