// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interconnect_attachment_group_configured_availability_sla.dart';

class const InterconnectAttachmentGroupConfigured({
  /// (Output)
  /// Which SLA this group is configured to support, and why this
  /// group does or does not meet that SLA's requirements.
  /// Structure is documented below.
  final pulumi.Input<
    List<InterconnectAttachmentGroupConfiguredAvailabilitySla>?
  >?
  availabilitySlas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilitySlas':
          ?pulumi.Input.mapOptionalInputValue<
            List<InterconnectAttachmentGroupConfiguredAvailabilitySla>,
            List<Map<String, dynamic>>
          >(
            availabilitySlas,
            (value) =>
                pulumi.Input.encodeList<
                  InterconnectAttachmentGroupConfiguredAvailabilitySla,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilitySlas: pulumi.decodeOptionalInput(
        map['availabilitySlas'],
        (value) => pulumi.decodeObjectList(
          value,
          InterconnectAttachmentGroupConfiguredAvailabilitySla.fromMap,
        ),
      ),
    );
  }
}
