// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interconnect_group_physical_structure_metro_facility.dart';

class const InterconnectGroupPhysicalStructureMetro({
  /// (Output)
  /// Facilities used to explain this blocker in more detail.
  /// Like physicalStructure.metros.facilities.facility, this is a numeric
  /// string like "5467".
  final pulumi.Input<List<InterconnectGroupPhysicalStructureMetroFacility>?>?
  facilities,

  /// (Output)
  /// The name of the metro, as a three-letter lowercase string
  /// like "iad". This is the first component of the location of
  /// Interconnects underneath this.
  final pulumi.Input<String?>? metro,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'facilities':
          ?pulumi.Input.mapOptionalInputValue<
            List<InterconnectGroupPhysicalStructureMetroFacility>,
            List<Map<String, dynamic>>
          >(
            facilities,
            (value) =>
                pulumi.Input.encodeList<
                  InterconnectGroupPhysicalStructureMetroFacility,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metro': ?metro,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      facilities: pulumi.decodeOptionalInput(
        map['facilities'],
        (value) => pulumi.decodeObjectList(
          value,
          InterconnectGroupPhysicalStructureMetroFacility.fromMap,
        ),
      ),
      metro: pulumi.decodeOptionalInput(map['metro'], pulumi.decodeString),
    );
  }
}
