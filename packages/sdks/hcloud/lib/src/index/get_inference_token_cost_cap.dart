// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetInferenceTokenCostCap {
  /// Amount without VAT as a decimal string.
  final pulumi.Input<String> net;

  /// Creates a new [GetInferenceTokenCostCap].
  /// [net] Amount without VAT as a decimal string.
  const GetInferenceTokenCostCap({
    required this.net,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'net': net,
    };
  }

  factory GetInferenceTokenCostCap.fromMap(Map<String, dynamic> map) {
    return GetInferenceTokenCostCap(
      net: pulumi.Input.fromValue(map['net'] as String),
    );
  }
}
