// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A rule governing the accessibility of a managed hsm pool from a specific service tags.
class const MHSMServiceTagRuleResponse({
  /// Name of the service tag.
  required final pulumi.Input<String> tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tag': tag};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(tag: pulumi.decodeInput(map['tag'], pulumi.decodeString));
  }
}
