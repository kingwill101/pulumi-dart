// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_input_attachment_automatic_input_failover_settings_failover_condition.dart';

class const ChannelInputAttachmentAutomaticInputFailoverSettings({
  /// Amount of time, in milliseconds, that a recovered input must have no failover conditions before it is considered healthy. This value is particularly important when `inputPreference` is set to `PRIMARY_INPUT_PREFERRED`, because after this time, MediaLive switches back to the primary input.
  final pulumi.Input<int?>? errorClearTimeMsec,

  /// Failover conditions. If any of these conditions occur, MediaLive fails over to the other input. See `failoverCondition` Block for details.
  final pulumi.Input<
    List<ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverCondition>?
  >?
  failoverConditions,

  /// Input preference when deciding which input to make active when a previously failed input has recovered.
  final pulumi.Input<String?>? inputPreference,

  /// Input ID of the secondary input in the automatic input failover pair.
  required final pulumi.Input<String> secondaryInputId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorClearTimeMsec': ?errorClearTimeMsec,
      'failoverConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverCondition
            >,
            List<Map<String, dynamic>>
          >(
            failoverConditions,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inputPreference': ?inputPreference,
      'secondaryInputId': secondaryInputId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorClearTimeMsec: pulumi.decodeOptionalInput(
        map['errorClearTimeMsec'],
        pulumi.decodeInt,
      ),
      failoverConditions: pulumi.decodeOptionalInput(
        map['failoverConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverCondition
              .fromMap,
        ),
      ),
      inputPreference: pulumi.decodeOptionalInput(
        map['inputPreference'],
        pulumi.decodeString,
      ),
      secondaryInputId: pulumi.decodeInput(
        map['secondaryInputId'],
        pulumi.decodeString,
      ),
    );
  }
}
