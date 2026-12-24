// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A network authorization rule that filters traffic based on IP address.
class const IpRuleResponse({
  /// IP mask.
  required final pulumi.Input<String> ipMask,

  /// List of access rights.
  required final pulumi.Input<List<String>> rights,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipMask': ipMask, 'rights': rights};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipMask: pulumi.decodeInput(map['ipMask'], pulumi.decodeString),
      rights: pulumi.decodeInput(
        map['rights'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
