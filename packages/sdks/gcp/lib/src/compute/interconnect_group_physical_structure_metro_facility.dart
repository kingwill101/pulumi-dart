// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interconnect_group_physical_structure_metro_facility_zone.dart';

class const InterconnectGroupPhysicalStructureMetroFacility({
  /// (Output)
  /// The ID of this facility, as a numeric string like
  /// "5467". This is the third component of the location of Interconnects
  /// in this facility.
  final pulumi.Input<String?>? facility,

  /// (Output)
  /// Zones used to explain this blocker in more detail.
  /// Zone names are "zone1" and/or "zone2".
  final pulumi.Input<
    List<InterconnectGroupPhysicalStructureMetroFacilityZone>?
  >?
  zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'facility': ?facility,
      'zones':
          ?pulumi.Input.mapOptionalInputValue<
            List<InterconnectGroupPhysicalStructureMetroFacilityZone>,
            List<Map<String, dynamic>>
          >(
            zones,
            (value) =>
                pulumi.Input.encodeList<
                  InterconnectGroupPhysicalStructureMetroFacilityZone,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      facility: pulumi.decodeOptionalInput(
        map['facility'],
        pulumi.decodeString,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeObjectList(
          value,
          InterconnectGroupPhysicalStructureMetroFacilityZone.fromMap,
        ),
      ),
    );
  }
}
