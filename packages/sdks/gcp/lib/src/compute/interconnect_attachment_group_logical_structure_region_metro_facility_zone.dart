// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InterconnectAttachmentGroupLogicalStructureRegionMetroFacilityZone({
  /// Attachments in the AttachmentGroup. Keys are arbitrary user-specified
  /// strings. Users are encouraged, but not required, to use their preferred
  /// format for resource links as keys.
  /// Note that there are add-members and remove-members methods in gcloud.
  /// The size of this map is limited by an "Attachments per group" quota.
  /// Structure is documented below.
  final pulumi.Input<List<String>?>? attachments,

  /// (Output)
  /// The zones that Attachments in this group are present
  /// in, in the given facilities.  This is inherited from their
  /// Interconnects.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'attachments': ?attachments, 'zone': ?zone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachments: pulumi.decodeOptionalInput(
        map['attachments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
