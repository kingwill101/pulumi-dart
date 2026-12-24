// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The action to take on DNS requests that match the DNS security rule.
class const DnsSecurityRuleActionResponse({
  /// The type of action to take.
  final pulumi.Input<String?>? actionType,

  /// The response code for block actions.
  final pulumi.Input<String?>? blockResponseCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': ?actionType,
      'blockResponseCode': ?blockResponseCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeOptionalInput(
        map['actionType'],
        pulumi.decodeString,
      ),
      blockResponseCode: pulumi.decodeOptionalInput(
        map['blockResponseCode'],
        pulumi.decodeString,
      ),
    );
  }
}
