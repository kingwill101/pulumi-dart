// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output.dart';
import 'channel_encoder_settings_output_group_output_group_settings.dart';

class const ChannelEncoderSettingsOutputGroup({
  /// Custom output group name defined by the user.
  final pulumi.Input<String?>? name,

  /// Settings associated with the output group. See `outputGroupSettings` Block for details.
  required final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettings
  >
  outputGroupSettings,

  /// List of outputs. See `outputs` Block for details.
  required final pulumi.Input<List<ChannelEncoderSettingsOutputGroupOutput>>
  outputs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'outputGroupSettings':
          pulumi.Input.mapInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettings,
            Map<String, dynamic>
          >(outputGroupSettings, (value) => value.toMap()),
      'outputs':
          pulumi.Input.mapInputValue<
            List<ChannelEncoderSettingsOutputGroupOutput>,
            List<Map<String, dynamic>>
          >(
            outputs,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelEncoderSettingsOutputGroupOutput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outputGroupSettings: pulumi.decodeObjectInput(
        map['outputGroupSettings'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettings.fromMap,
      ),
      outputs: pulumi.decodeInput(
        map['outputs'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelEncoderSettingsOutputGroupOutput.fromMap,
        ),
      ),
    );
  }
}
