// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistryApprovalConfiguration({
  /// Set of rules that determine which registry records are automatically approved on submission. Valid values: `APPROVE_ALL`. When omitted or empty, submitted records require manual review.
  final pulumi.Input<List<String>?>? autoApprovalRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'autoApprovalRules': ?autoApprovalRules};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoApprovalRules: pulumi.decodeOptionalInput(
        map['autoApprovalRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
