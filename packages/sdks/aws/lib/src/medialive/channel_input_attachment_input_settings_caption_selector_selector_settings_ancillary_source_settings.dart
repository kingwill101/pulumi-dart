// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelInputAttachmentInputSettingsCaptionSelectorSelectorSettingsAncillarySourceSettings({
  /// Captions channel, from 1 to 4, to extract from the ancillary captions. Complete this field if you plan to convert the ancillary captions to another format. Leave blank if you plan to choose Embedded as the captions destination in the output, because MediaLive ignores the field.
  final pulumi.Input<int?>? sourceAncillaryChannelNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceAncillaryChannelNumber': ?sourceAncillaryChannelNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceAncillaryChannelNumber: pulumi.decodeOptionalInput(
        map['sourceAncillaryChannelNumber'],
        pulumi.decodeInt,
      ),
    );
  }
}
