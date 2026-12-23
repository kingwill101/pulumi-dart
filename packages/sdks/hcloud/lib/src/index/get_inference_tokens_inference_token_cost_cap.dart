// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetInferenceTokensInferenceTokenCostCap {
  /// Amount without VAT as a decimal string.
  final pulumi.Input<String> net;

  /// Creates a new [GetInferenceTokensInferenceTokenCostCap].
  /// [net] Amount without VAT as a decimal string.
  const GetInferenceTokensInferenceTokenCostCap({
    required this.net,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'net': net,
    };
  }

  factory GetInferenceTokensInferenceTokenCostCap.fromMap(Map<String, dynamic> map) {
    return GetInferenceTokensInferenceTokenCostCap(
      net: pulumi.Input.fromValue(map['net'] as String),
    );
  }
}
