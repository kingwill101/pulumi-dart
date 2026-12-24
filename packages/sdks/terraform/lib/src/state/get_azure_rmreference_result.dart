// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAzureRMReference.
class const GetAzureRMReferenceResult({
  /// The outputs displayed from Terraform state.
  final Map<String, dynamic>? outputs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'outputs': ?outputs};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      outputs: pulumi.decodeOptional(
        map['outputs'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
    );
  }
}
