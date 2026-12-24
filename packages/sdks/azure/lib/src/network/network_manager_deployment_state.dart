// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NetworkManagerDeployment resources.
class const NetworkManagerDeploymentState({
  /// A list of Network Manager Configuration IDs which should be aligned with `scopeAccess`.
  final pulumi.Input<List<String>?>? configurationIds,

  /// Specifies the location which the configurations will be deployed to. Changing this forces a new Network Manager Deployment to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the ID of the Network Manager. Changing this forces a new Network Manager Deployment to be created.
  final pulumi.Input<String?>? networkManagerId,

  /// Specifies the configuration deployment type. Possible values are `Connectivity`, `SecurityAdmin` and `Routing`. Changing this forces a new Network Manager Deployment to be created.
  final pulumi.Input<String?>? scopeAccess,

  /// A mapping of key values pairs that can be used to keep the deployment up with the Network Manager configurations and rules.
  final pulumi.Input<Map<String, String>?>? triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationIds': ?configurationIds,
      'location': ?location,
      'networkManagerId': ?networkManagerId,
      'scopeAccess': ?scopeAccess,
      'triggers': ?triggers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationIds: pulumi.decodeOptionalInput(
        map['configurationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkManagerId: pulumi.decodeOptionalInput(
        map['networkManagerId'],
        pulumi.decodeString,
      ),
      scopeAccess: pulumi.decodeOptionalInput(
        map['scopeAccess'],
        pulumi.decodeString,
      ),
      triggers: pulumi.decodeOptionalInput(
        map['triggers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
