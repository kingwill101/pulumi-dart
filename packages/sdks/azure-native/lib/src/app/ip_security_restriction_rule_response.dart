// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Rule to restrict incoming IP address.
class const IpSecurityRestrictionRuleResponse({
  /// Allow or Deny rules to determine for incoming IP. Note: Rules can only consist of ALL Allow or ALL Deny
  required final pulumi.Input<String> action,

  /// Describe the IP restriction rule that is being sent to the container-app. This is an optional field.
  final pulumi.Input<String?>? description,

  /// CIDR notation to match incoming IP address
  required final pulumi.Input<String> ipAddressRange,

  /// Name for the IP restriction rule.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'description': ?description,
      'ipAddressRange': ipAddressRange,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ipAddressRange: pulumi.decodeInput(
        map['ipAddressRange'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
