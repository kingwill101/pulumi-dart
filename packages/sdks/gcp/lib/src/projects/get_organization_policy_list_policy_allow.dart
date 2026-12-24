// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOrganizationPolicyListPolicyAllow({
  /// The policy allows or denies all values.
  required final pulumi.Input<bool> all,

  /// The policy can define specific values that are allowed or denied.
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'all': all, 'values': values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      all: pulumi.decodeInput(map['all'], pulumi.decodeBool),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
