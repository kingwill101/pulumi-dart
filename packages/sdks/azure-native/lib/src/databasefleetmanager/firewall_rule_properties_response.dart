// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A Firewall rule properties.
class const FirewallRulePropertiesResponse({
  /// End IP address.
  final pulumi.Input<String?>? endIpAddress,

  /// Provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// Start IP address.
  final pulumi.Input<String?>? startIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endIpAddress': ?endIpAddress,
      'provisioningState': provisioningState,
      'startIpAddress': ?startIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endIpAddress: pulumi.decodeOptionalInput(
        map['endIpAddress'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      startIpAddress: pulumi.decodeOptionalInput(
        map['startIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
