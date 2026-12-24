// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the availability set resource settings.
class const AvailabilitySetResourceSettingsResponse({
  /// Gets or sets the target fault domain.
  final pulumi.Input<int?>? faultDomain,

  /// The resource type. For example, the value can be Microsoft.Compute/virtualMachines.
  /// Expected value is 'Microsoft.Compute/availabilitySets'.
  required final pulumi.Input<String> resourceType,

  /// Gets or sets the Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Gets or sets the target resource group name.
  final pulumi.Input<String?>? targetResourceGroupName,

  /// Gets or sets the target Resource name.
  final pulumi.Input<String?>? targetResourceName,

  /// Gets or sets the target update domain.
  final pulumi.Input<int?>? updateDomain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'faultDomain': ?faultDomain,
      'resourceType': resourceType,
      'tags': ?tags,
      'targetResourceGroupName': ?targetResourceGroupName,
      'targetResourceName': ?targetResourceName,
      'updateDomain': ?updateDomain,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      faultDomain: pulumi.decodeOptionalInput(
        map['faultDomain'],
        pulumi.decodeInt,
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetResourceGroupName: pulumi.decodeOptionalInput(
        map['targetResourceGroupName'],
        pulumi.decodeString,
      ),
      targetResourceName: pulumi.decodeOptionalInput(
        map['targetResourceName'],
        pulumi.decodeString,
      ),
      updateDomain: pulumi.decodeOptionalInput(
        map['updateDomain'],
        pulumi.decodeInt,
      ),
    );
  }
}
