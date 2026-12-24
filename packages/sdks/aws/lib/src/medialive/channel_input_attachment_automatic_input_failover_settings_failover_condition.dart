// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_input_attachment_automatic_input_failover_settings_failover_condition_failover_condition_settings.dart';

class const ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverCondition({
  /// Failover condition type-specific settings. See `failoverConditionSettings` Block for details.
  final pulumi.Input<
    ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverConditionFailoverConditionSettings?
  >?
  failoverConditionSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failoverConditionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverConditionFailoverConditionSettings,
            Map<String, dynamic>
          >(failoverConditionSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failoverConditionSettings: pulumi.decodeOptionalObjectInput(
        map['failoverConditionSettings'],
        ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverConditionFailoverConditionSettings
            .fromMap,
      ),
    );
  }
}
