// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class InferenceTokenCostCap {
  /// Amount without VAT as a decimal string.
  final pulumi.Input<String> net;

  /// Creates a new [InferenceTokenCostCap].
  /// [net] Amount without VAT as a decimal string.
  const InferenceTokenCostCap({
    required this.net,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'net': net,
    };
  }

  factory InferenceTokenCostCap.fromMap(Map<String, dynamic> map) {
    return InferenceTokenCostCap(
      net: pulumi.Input.fromValue(map['net'] as String),
    );
  }
}
