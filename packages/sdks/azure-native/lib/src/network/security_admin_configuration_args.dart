// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_security_admin_configuration_args_doc}
/// The set of arguments for SecurityAdminConfiguration.
/// {@endtemplate}
/// {@macro pulumi_network_security_admin_configuration_args_doc}
class const SecurityAdminConfigurationArgs({
  /// Enum list of network intent policy based services.
  final pulumi.Input<List<dynamic>?>? applyOnNetworkIntentPolicyBasedServices,

  /// The name of the network manager Security Configuration.
  final pulumi.Input<String?>? configurationName,

  /// A description of the security configuration.
  final pulumi.Input<String?>? description,

  /// Determine update behavior for changes to network groups referenced within the rules in this configuration.
  final pulumi.Input<dynamic>? networkGroupAddressSpaceAggregationOption,

  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyOnNetworkIntentPolicyBasedServices':
          ?applyOnNetworkIntentPolicyBasedServices,
      'configurationName': ?configurationName,
      'description': ?description,
      'networkGroupAddressSpaceAggregationOption':
          ?networkGroupAddressSpaceAggregationOption,
      'networkManagerName': networkManagerName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyOnNetworkIntentPolicyBasedServices: pulumi.decodeOptionalInput(
        map['applyOnNetworkIntentPolicyBasedServices'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      configurationName: pulumi.decodeOptionalInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      networkGroupAddressSpaceAggregationOption: pulumi.decodeOptionalInput(
        map['networkGroupAddressSpaceAggregationOption'],
        (value) => value,
      ),
      networkManagerName: pulumi.decodeInput(
        map['networkManagerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
