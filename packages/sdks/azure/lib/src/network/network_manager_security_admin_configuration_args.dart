// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_network_manager_security_admin_configuration_network_manager_security_admin_configuration_args_doc}
/// The set of arguments for NetworkManagerSecurityAdminConfiguration.
/// {@endtemplate}
/// {@macro pulumi_network_network_manager_security_admin_configuration_network_manager_security_admin_configuration_args_doc}
class const NetworkManagerSecurityAdminConfigurationArgs({
  /// A list of network intent policy based services. Possible values are `All`, `None` and `AllowRulesOnly`. Exactly one value should be set. The `All` option requires `Microsoft.Network/AllowAdminRulesOnNipBasedServices` feature registration to Subscription. Please see [this document](https://learn.microsoft.com/en-us/azure/virtual-network-manager/concept-security-admins#network-intent-policies-and-security-admin-rules) for more information.
  final pulumi.Input<String?>? applyOnNetworkIntentPolicyBasedServices,

  /// A description of the Security Admin Configuration.
  final pulumi.Input<String?>? description,

  /// Specifies the name which should be used for this Network Manager Security Admin Configuration. Changing this forces a new Network Manager Security Admin Configuration to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the Network Manager Security Admin Configuration. Changing this forces a new Network Manager Security Admin Configuration to be created.
  required final pulumi.Input<String> networkManagerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyOnNetworkIntentPolicyBasedServices':
          ?applyOnNetworkIntentPolicyBasedServices,
      'description': ?description,
      'name': ?name,
      'networkManagerId': networkManagerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyOnNetworkIntentPolicyBasedServices: pulumi.decodeOptionalInput(
        map['applyOnNetworkIntentPolicyBasedServices'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkManagerId: pulumi.decodeInput(
        map['networkManagerId'],
        pulumi.decodeString,
      ),
    );
  }
}
