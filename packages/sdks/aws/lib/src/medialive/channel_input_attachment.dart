// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_input_attachment_automatic_input_failover_settings.dart';
import 'channel_input_attachment_input_settings.dart';

class const ChannelInputAttachment({
  /// Settings that define the conditions for declaring the input unhealthy and failing over to a different input. See `automaticInputFailoverSettings` Block for details.
  final pulumi.Input<ChannelInputAttachmentAutomaticInputFailoverSettings?>?
  automaticInputFailoverSettings,

  /// User-specified name for the attachment.
  required final pulumi.Input<String> inputAttachmentName,

  /// ID of the input.
  required final pulumi.Input<String> inputId,

  /// Settings of an input. See `inputSettings` Block for details.
  final pulumi.Input<ChannelInputAttachmentInputSettings?>? inputSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticInputFailoverSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentAutomaticInputFailoverSettings,
            Map<String, dynamic>
          >(automaticInputFailoverSettings, (value) => value.toMap()),
      'inputAttachmentName': inputAttachmentName,
      'inputId': inputId,
      'inputSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentInputSettings,
            Map<String, dynamic>
          >(inputSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticInputFailoverSettings: pulumi.decodeOptionalObjectInput(
        map['automaticInputFailoverSettings'],
        ChannelInputAttachmentAutomaticInputFailoverSettings.fromMap,
      ),
      inputAttachmentName: pulumi.decodeInput(
        map['inputAttachmentName'],
        pulumi.decodeString,
      ),
      inputId: pulumi.decodeInput(map['inputId'], pulumi.decodeString),
      inputSettings: pulumi.decodeOptionalObjectInput(
        map['inputSettings'],
        ChannelInputAttachmentInputSettings.fromMap,
      ),
    );
  }
}
