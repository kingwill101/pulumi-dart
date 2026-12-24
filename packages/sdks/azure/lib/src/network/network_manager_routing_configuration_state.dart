// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NetworkManagerRoutingConfiguration resources.
class const NetworkManagerRoutingConfigurationState({
  /// The description of the Network Manager Routing Configuration.
  final pulumi.Input<String?>? description,

  /// The name which should be used for this Network Manager Routing Configuration. Changing this forces a new Network Manager Routing Configuration to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Network Manager. Changing this forces a new Network Manager Routing Configuration to be created.
  final pulumi.Input<String?>? networkManagerId,

  /// The route table usage mode for the Network Manager Routing Configuration. Possible values are `ManagedOnly` and `UseExisting`. Defaults to `ManagedOnly`.
  final pulumi.Input<String?>? routeTableUsageMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'networkManagerId': ?networkManagerId,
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
      networkManagerId: pulumi.decodeOptionalInput(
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
