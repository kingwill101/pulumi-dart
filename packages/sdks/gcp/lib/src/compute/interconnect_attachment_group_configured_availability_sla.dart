// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interconnect_attachment_group_configured_availability_sla_intended_sla_blocker.dart';

class const InterconnectAttachmentGroupConfiguredAvailabilitySla({
  /// (Output)
  /// Which SLA this group supports. Options are the same as the
  /// intent.
  final pulumi.Input<String?>? effectiveSla,

  /// (Output)
  /// Reasons why configuration.availabilitySLA.sla differs from
  /// intent.availabilitySLA. This list is empty if and only if those are the
  /// same.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      InterconnectAttachmentGroupConfiguredAvailabilitySlaIntendedSlaBlocker
    >?
  >?
  intendedSlaBlockers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effectiveSla': ?effectiveSla,
      'intendedSlaBlockers':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              InterconnectAttachmentGroupConfiguredAvailabilitySlaIntendedSlaBlocker
            >,
            List<Map<String, dynamic>>
          >(
            intendedSlaBlockers,
            (value) =>
                pulumi.Input.encodeList<
                  InterconnectAttachmentGroupConfiguredAvailabilitySlaIntendedSlaBlocker,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effectiveSla: pulumi.decodeOptionalInput(
        map['effectiveSla'],
        pulumi.decodeString,
      ),
      intendedSlaBlockers: pulumi.decodeOptionalInput(
        map['intendedSlaBlockers'],
        (value) => pulumi.decodeObjectList(
          value,
          InterconnectAttachmentGroupConfiguredAvailabilitySlaIntendedSlaBlocker
              .fromMap,
        ),
      ),
    );
  }
}
