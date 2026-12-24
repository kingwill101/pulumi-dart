// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_flow_knowledge_connector_settings_trigger_fulfillment_message_mixed_audio_segment.dart';

class const CxFlowKnowledgeConnectorSettingsTriggerFulfillmentMessageMixedAudio({
  /// Segments this audio response is composed of.
  final pulumi.Input<
    List<
      CxFlowKnowledgeConnectorSettingsTriggerFulfillmentMessageMixedAudioSegment
    >?
  >?
  segments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'segments':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              CxFlowKnowledgeConnectorSettingsTriggerFulfillmentMessageMixedAudioSegment
            >,
            List<Map<String, dynamic>>
          >(
            segments,
            (value) =>
                pulumi.Input.encodeList<
                  CxFlowKnowledgeConnectorSettingsTriggerFulfillmentMessageMixedAudioSegment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      segments: pulumi.decodeOptionalInput(
        map['segments'],
        (value) => pulumi.decodeObjectList(
          value,
          CxFlowKnowledgeConnectorSettingsTriggerFulfillmentMessageMixedAudioSegment
              .fromMap,
        ),
      ),
    );
  }
}
