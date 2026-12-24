// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VirtualNetworkAppliance resources.
class const VirtualNetworkApplianceState({
  /// The name which should be used for this Palo Alto Local Network Virtual Appliance. Changing this forces a new Palo Alto Local Network Virtual Appliance to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Virtual Hub to deploy this appliance onto. Changing this forces a new Palo Alto Local Network Virtual Appliance to be created.
  ///
  /// &gt; **Note:** THe Virtual Hub must be created with the tag `"hubSaaSPreview" = "true"` to be compatible with this resource.
  final pulumi.Input<String?>? virtualHubId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'virtualHubId': ?virtualHubId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      virtualHubId: pulumi.decodeOptionalInput(
        map['virtualHubId'],
        pulumi.decodeString,
      ),
    );
  }
}
