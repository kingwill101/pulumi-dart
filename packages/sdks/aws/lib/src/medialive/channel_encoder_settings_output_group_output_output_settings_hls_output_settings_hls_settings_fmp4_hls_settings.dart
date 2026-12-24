// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettingsFmp4HlsSettings({
  /// List of audio rendition sets, separated by commas.
  final pulumi.Input<String?>? audioRenditionSets,

  /// When set to `passthrough`, passes through Nielsen ID3.
  final pulumi.Input<String?>? nielsenId3Behavior,

  /// When set to `passthrough`, passes through timed metadata.
  final pulumi.Input<String?>? timedMetadataBehavior,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioRenditionSets': ?audioRenditionSets,
      'nielsenId3Behavior': ?nielsenId3Behavior,
      'timedMetadataBehavior': ?timedMetadataBehavior,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioRenditionSets: pulumi.decodeOptionalInput(
        map['audioRenditionSets'],
        pulumi.decodeString,
      ),
      nielsenId3Behavior: pulumi.decodeOptionalInput(
        map['nielsenId3Behavior'],
        pulumi.decodeString,
      ),
      timedMetadataBehavior: pulumi.decodeOptionalInput(
        map['timedMetadataBehavior'],
        pulumi.decodeString,
      ),
    );
  }
}
