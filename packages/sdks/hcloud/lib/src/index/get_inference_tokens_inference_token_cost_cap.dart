// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInferenceTokensInferenceTokenCostCap({
  /// Amount without VAT as a decimal string.
  required final pulumi.Input<String> net,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'net': net};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(net: pulumi.decodeInput(map['net'], pulumi.decodeString));
  }
}
