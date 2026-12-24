// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_network_manager_routing_configuration_network_manager_routing_configuration_args_doc}
/// The set of arguments for NetworkManagerRoutingConfiguration.
/// {@endtemplate}
/// {@macro pulumi_network_network_manager_routing_configuration_network_manager_routing_configuration_args_doc}
class const NetworkManagerRoutingConfigurationArgs({
  /// The description of the Network Manager Routing Configuration.
  final pulumi.Input<String?>? description,

  /// The name which should be used for this Network Manager Routing Configuration. Changing this forces a new Network Manager Routing Configuration to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Network Manager. Changing this forces a new Network Manager Routing Configuration to be created.
  required final pulumi.Input<String> networkManagerId,

  /// The route table usage mode for the Network Manager Routing Configuration. Possible values are `ManagedOnly` and `UseExisting`. Defaults to `ManagedOnly`.
  final pulumi.Input<String?>? routeTableUsageMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'networkManagerId': networkManagerId,
      'routeTableUsageMode': ?routeTableUsageMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkManagerId: pulumi.decodeInput(
        map['networkManagerId'],
        pulumi.decodeString,
      ),
      routeTableUsageMode: pulumi.decodeOptionalInput(
        map['routeTableUsageMode'],
        pulumi.decodeString,
      ),
    );
  }
}
