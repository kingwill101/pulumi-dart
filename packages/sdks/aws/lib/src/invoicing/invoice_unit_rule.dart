// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InvoiceUnitRule({
  /// Set of AWS account IDs included in this invoice unit.
  required final pulumi.Input<List<String>> linkedAccounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'linkedAccounts': linkedAccounts};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkedAccounts: pulumi.decodeInput(
        map['linkedAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
