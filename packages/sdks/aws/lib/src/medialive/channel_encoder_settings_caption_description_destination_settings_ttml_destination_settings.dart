// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsCaptionDescriptionDestinationSettingsTtmlDestinationSettings({
  /// Whether to include style information when writing the TTML captions. This field is not currently supported and does not affect the output styling. Leave the default value.
  required final pulumi.Input<String> styleControl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'styleControl': styleControl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      styleControl: pulumi.decodeInput(
        map['styleControl'],
        pulumi.decodeString,
      ),
    );
  }
}
