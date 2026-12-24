// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Rules for the InternetGateways
class const RuleProperties({
  /// Specify action.
  required final pulumi.Input<dynamic> action,

  /// List of Addresses to be allowed or denied.
  required final pulumi.Input<List<String>> addressList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': action, 'addressList': addressList};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], (value) => value),
      addressList: pulumi.decodeInput(
        map['addressList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
