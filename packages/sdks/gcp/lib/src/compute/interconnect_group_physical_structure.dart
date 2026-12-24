// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interconnect_group_physical_structure_metro.dart';

class const InterconnectGroupPhysicalStructure({
  /// (Output)
  /// Metros used to explain this blocker in more detail.
  /// These are three-letter lowercase strings like "iad". A blocker like
  /// INCOMPATIBLE_METROS will specify the problematic metros in this
  /// field.
  final pulumi.Input<List<InterconnectGroupPhysicalStructureMetro>?>? metros,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metros':
          ?pulumi.Input.mapOptionalInputValue<
            List<InterconnectGroupPhysicalStructureMetro>,
            List<Map<String, dynamic>>
          >(
            metros,
            (value) =>
                pulumi.Input.encodeList<
                  InterconnectGroupPhysicalStructureMetro,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metros: pulumi.decodeOptionalInput(
        map['metros'],
        (value) => pulumi.decodeObjectList(
          value,
          InterconnectGroupPhysicalStructureMetro.fromMap,
        ),
      ),
    );
  }
}
