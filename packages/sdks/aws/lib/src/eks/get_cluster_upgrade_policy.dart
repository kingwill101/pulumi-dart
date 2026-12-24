// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterUpgradePolicy({
  /// Support type to use for the cluster.
  required final pulumi.Input<String> supportType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'supportType': supportType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      supportType: pulumi.decodeInput(map['supportType'], pulumi.decodeString),
    );
  }
}
