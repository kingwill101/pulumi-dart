// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A set of Compute Engine Confidential VM instance options.
class const GceConfidentialInstanceConfigResponseWorkstationsV1beta({
  /// Optional. Whether the instance has confidential compute enabled.
  required final pulumi.Input<bool> enableConfidentialCompute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableConfidentialCompute': enableConfidentialCompute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableConfidentialCompute: pulumi.decodeInput(
        map['enableConfidentialCompute'],
        pulumi.decodeBool,
      ),
    );
  }
}
