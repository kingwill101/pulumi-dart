// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegistryApprovalConfiguration({
  /// Set of rules that determine which registry records are automatically approved on submission. When empty, submitted records require manual review.
  required final pulumi.Input<List<String>> autoApprovalRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'autoApprovalRules': autoApprovalRules};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoApprovalRules: pulumi.decodeInput(
        map['autoApprovalRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
