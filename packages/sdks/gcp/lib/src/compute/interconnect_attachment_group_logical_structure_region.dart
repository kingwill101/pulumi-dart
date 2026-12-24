// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interconnect_attachment_group_logical_structure_region_metro.dart';

class const InterconnectAttachmentGroupLogicalStructureRegion({
  /// (Output)
  /// Metros used to explain this blocker in more detail.
  /// These are three-letter lowercase strings like "iad". This will be set
  /// for some blockers (like NO_ATTACHMENTS_IN_METRO_AND_ZONE) but does
  /// not apply to others.
  final pulumi.Input<
    List<InterconnectAttachmentGroupLogicalStructureRegionMetro>?
  >?
  metros,

  /// (Output)
  /// The name of a region, like "us-central1".
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metros':
          ?pulumi.Input.mapOptionalInputValue<
            List<InterconnectAttachmentGroupLogicalStructureRegionMetro>,
            List<Map<String, dynamic>>
          >(
            metros,
            (value) =>
                pulumi.Input.encodeList<
                  InterconnectAttachmentGroupLogicalStructureRegionMetro,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metros: pulumi.decodeOptionalInput(
        map['metros'],
        (value) => pulumi.decodeObjectList(
          value,
          InterconnectAttachmentGroupLogicalStructureRegionMetro.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
