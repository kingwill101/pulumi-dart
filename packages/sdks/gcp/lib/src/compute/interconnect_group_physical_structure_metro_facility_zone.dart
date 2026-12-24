// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InterconnectGroupPhysicalStructureMetroFacilityZone({
  /// Interconnects in the InterconnectGroup. Keys are arbitrary user-specified
  /// strings. Users are encouraged, but not required, to use their preferred
  /// format for resource links as keys.
  /// Note that there are add-members and remove-members methods in gcloud.
  /// The size of this map is limited by an "Interconnects per group" quota.
  /// Structure is documented below.
  final pulumi.Input<List<String>?>? interconnects,

  /// (Output)
  /// The name of the zone, either "zone1" or "zone2".
  /// This is the second component of the location of Interconnects in
  /// this facility.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'interconnects': ?interconnects, 'zone': ?zone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interconnects: pulumi.decodeOptionalInput(
        map['interconnects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
