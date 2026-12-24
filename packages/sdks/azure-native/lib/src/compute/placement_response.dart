// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the user-defined constraints for resource hardware placement.
class const PlacementResponse({
  /// This property supplements the 'zonePlacementPolicy' property. If 'zonePlacementPolicy' is set to 'Any'/'Auto', availability zone selected by the system must not be present in the list of availability zones passed with 'excludeZones'. If 'excludeZones' is not provided, all availability zones in region will be considered for selection.
  final pulumi.Input<List<String>?>? excludeZones,

  /// This property supplements the 'zonePlacementPolicy' property. If 'zonePlacementPolicy' is set to 'Any'/'Auto', availability zone selected by the system must be present in the list of availability zones passed with 'includeZones'. If 'includeZones' is not provided, all availability zones in region will be considered for selection.
  final pulumi.Input<List<String>?>? includeZones,

  /// Specifies the policy for resource's placement in availability zone. Possible values are: **Any** (used for Virtual Machines), **Auto** (used for Virtual Machine Scale Sets) - An availability zone will be automatically picked by system as part of resource creation.
  final pulumi.Input<String?>? zonePlacementPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeZones': ?excludeZones,
      'includeZones': ?includeZones,
      'zonePlacementPolicy': ?zonePlacementPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeZones: pulumi.decodeOptionalInput(
        map['excludeZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeZones: pulumi.decodeOptionalInput(
        map['includeZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zonePlacementPolicy: pulumi.decodeOptionalInput(
        map['zonePlacementPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
