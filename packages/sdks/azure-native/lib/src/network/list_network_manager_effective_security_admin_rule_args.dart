// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_list_network_manager_effective_security_admin_rule_args_doc}
/// Arguments for listNetworkManagerEffectiveSecurityAdminRule.
/// {@endtemplate}
/// {@macro pulumi_network_list_network_manager_effective_security_admin_rule_args_doc}
class const ListNetworkManagerEffectiveSecurityAdminRuleArgs({
  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// When present, the value can be passed to a subsequent query call (together with the same query and scopes used in the current request) to retrieve the next page of data.
  final pulumi.Input<String?>? skipToken,

  /// The name of the virtual network.
  required final pulumi.Input<String> virtualNetworkName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'skipToken': ?skipToken,
      'virtualNetworkName': virtualNetworkName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skipToken: pulumi.decodeOptionalInput(
        map['skipToken'],
        pulumi.decodeString,
      ),
      virtualNetworkName: pulumi.decodeInput(
        map['virtualNetworkName'],
        pulumi.decodeString,
      ),
    );
  }
}
