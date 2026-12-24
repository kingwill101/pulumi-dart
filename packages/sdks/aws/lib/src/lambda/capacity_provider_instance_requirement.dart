// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CapacityProviderInstanceRequirement({
  /// List of allowed instance types (e.g., `["m5.xlarge"]`).
  required final pulumi.Input<List<String>> allowedInstanceTypes,

  /// List of CPU architectures. Valid values are `["x8664"]` and `["arm64"]`.
  required final pulumi.Input<List<String>> architectures,

  /// List of excluded instance types. You can specify only one of `allowedInstanceTypes` or `excludedInstanceTypes`.
  required final pulumi.Input<List<String>> excludedInstanceTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedInstanceTypes': allowedInstanceTypes,
      'architectures': architectures,
      'excludedInstanceTypes': excludedInstanceTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedInstanceTypes: pulumi.decodeInput(
        map['allowedInstanceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      architectures: pulumi.decodeInput(
        map['architectures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludedInstanceTypes: pulumi.decodeInput(
        map['excludedInstanceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
