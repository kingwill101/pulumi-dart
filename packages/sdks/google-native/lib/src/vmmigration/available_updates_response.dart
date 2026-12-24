// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'appliance_version_response.dart';

/// Holds informatiom about the available versions for upgrade.
class const AvailableUpdatesResponse({
  /// The latest version for in place update. The current appliance can be updated to this version using the API or m4c CLI.
  required final pulumi.Input<ApplianceVersionResponse> inPlaceUpdate,

  /// The newest deployable version of the appliance. The current appliance can't be updated into this version, and the owner must manually deploy this OVA to a new appliance.
  required final pulumi.Input<ApplianceVersionResponse> newDeployableAppliance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inPlaceUpdate':
          pulumi.Input.mapInputValue<
            ApplianceVersionResponse,
            Map<String, dynamic>
          >(inPlaceUpdate, (value) => value.toMap()),
      'newDeployableAppliance':
          pulumi.Input.mapInputValue<
            ApplianceVersionResponse,
            Map<String, dynamic>
          >(newDeployableAppliance, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inPlaceUpdate: pulumi.decodeObjectInput(
        map['inPlaceUpdate'],
        ApplianceVersionResponse.fromMap,
      ),
      newDeployableAppliance: pulumi.decodeObjectInput(
        map['newDeployableAppliance'],
        ApplianceVersionResponse.fromMap,
      ),
    );
  }
}
