// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudngfw_get_firewall_support_info_args_doc}
/// Arguments for getFirewallSupportInfo.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_get_firewall_support_info_args_doc}
class const GetFirewallSupportInfoArgs({
  /// email address on behalf of which this API called
  final pulumi.Input<String?>? email,

  /// Firewall resource name
  required final pulumi.Input<String> firewallName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': ?email,
      'firewallName': firewallName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      firewallName: pulumi.decodeInput(
        map['firewallName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
