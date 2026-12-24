// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountNetworkInjection({
  /// The feature that network injection is applied to.
  required final pulumi.Input<String> scenario,

  /// The ID of the subnet which is able to access this Cognitive Services Account.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scenario': scenario, 'subnetId': subnetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scenario: pulumi.decodeInput(map['scenario'], pulumi.decodeString),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
