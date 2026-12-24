// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A set of Confidential Instance options.
class const ConfidentialInstanceConfigResponseComputeBeta({
  /// Defines the type of technology used by the confidential instance.
  required final pulumi.Input<String> confidentialInstanceType,

  /// Defines whether the instance should have confidential compute enabled.
  required final pulumi.Input<bool> enableConfidentialCompute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidentialInstanceType': confidentialInstanceType,
      'enableConfidentialCompute': enableConfidentialCompute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidentialInstanceType: pulumi.decodeInput(
        map['confidentialInstanceType'],
        pulumi.decodeString,
      ),
      enableConfidentialCompute: pulumi.decodeInput(
        map['enableConfidentialCompute'],
        pulumi.decodeBool,
      ),
    );
  }
}
