// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'appliance_version_response_vmmigration_v1alpha1.dart';

/// Holds informatiom about the available versions for upgrade.
class const AvailableUpdatesResponseVmmigrationV1alpha1({
  /// The latest version for in place update. The current appliance can be updated to this version using the API or m4c CLI.
  required final pulumi.Input<ApplianceVersionResponseVmmigrationV1alpha1>
  inPlaceUpdate,

  /// The newest deployable version of the appliance. The current appliance can't be updated into this version, and the owner must manually deploy this OVA to a new appliance.
  required final pulumi.Input<ApplianceVersionResponseVmmigrationV1alpha1>
  newDeployableAppliance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inPlaceUpdate':
          pulumi.Input.mapInputValue<
            ApplianceVersionResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(inPlaceUpdate, (value) => value.toMap()),
      'newDeployableAppliance':
          pulumi.Input.mapInputValue<
            ApplianceVersionResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(newDeployableAppliance, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inPlaceUpdate: pulumi.decodeObjectInput(
        map['inPlaceUpdate'],
        ApplianceVersionResponseVmmigrationV1alpha1.fromMap,
      ),
      newDeployableAppliance: pulumi.decodeObjectInput(
        map['newDeployableAppliance'],
        ApplianceVersionResponseVmmigrationV1alpha1.fromMap,
      ),
    );
  }
}
