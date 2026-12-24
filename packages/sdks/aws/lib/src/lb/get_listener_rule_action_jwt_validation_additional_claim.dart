// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetListenerRuleActionJwtValidationAdditionalClaim({
  /// Format of the claim value.
  required final pulumi.Input<String> format,

  /// Name of the claim to validate.
  required final pulumi.Input<String> name,

  /// Set of source IP addresses in CIDR format for Application Load Balancers
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'format': format, 'name': name, 'values': values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
