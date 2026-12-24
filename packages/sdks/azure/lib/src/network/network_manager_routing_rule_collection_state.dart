// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NetworkManagerRoutingRuleCollection resources.
class const NetworkManagerRoutingRuleCollectionState({
  /// Whether to enable the BGP route propagation. Defaults to `false`.
  final pulumi.Input<bool?>? bgpRoutePropagationEnabled,

  /// The description of the Network Manager Routing Rule Collection.
  final pulumi.Input<String?>? description,

  /// The name which should be used for this Network Manager Routing Rule Collection. Changing this forces a new Network Manager Routing Rule Collection to be created.
  final pulumi.Input<String?>? name,

  /// A list of Network Group IDs which this Network Manager Routing Rule Collection applies to.
  final pulumi.Input<List<String>?>? networkGroupIds,

  /// The ID of the Network Manager Routing Configuration. Changing this forces a new Network Manager Routing Rule Collection to be created.
  final pulumi.Input<String?>? routingConfigurationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpRoutePropagationEnabled': ?bgpRoutePropagationEnabled,
      'description': ?description,
      'name': ?name,
      'networkGroupIds': ?networkGroupIds,
      'routingConfigurationId': ?routingConfigurationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpRoutePropagationEnabled: pulumi.decodeOptionalInput(
        map['bgpRoutePropagationEnabled'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkGroupIds: pulumi.decodeOptionalInput(
        map['networkGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      routingConfigurationId: pulumi.decodeOptionalInput(
        map['routingConfigurationId'],
        pulumi.decodeString,
      ),
    );
  }
}
