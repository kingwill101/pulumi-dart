// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_topic_message_transform_ai_inference.dart';
import 'get_topic_message_transform_compression.dart';
import 'get_topic_message_transform_javascript_udf.dart';

class const GetTopicMessageTransform({
  /// AI Inference. Specifies the Vertex AI endpoint that inference
  /// requests built from the Pub/Sub message data and provided parameters will
  /// be sent to.
  required final pulumi.Input<List<GetTopicMessageTransformAiInference>>
  aiInferences,

  /// Configuration for compressing/decompressing message data using a
  /// user-specified compression algorithm.
  required final pulumi.Input<List<GetTopicMessageTransformCompression>>
  compressions,

  /// Controls whether or not to use this transform. If not set or 'false',
  /// the transform will be applied to messages. Default: 'true'.
  required final pulumi.Input<bool> disabled,

  /// Javascript User Defined Function. If multiple Javascript UDFs are specified on a resource,
  /// each one must have a unique 'function_name'.
  required final pulumi.Input<List<GetTopicMessageTransformJavascriptUdf>>
  javascriptUdfs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiInferences':
          pulumi.Input.mapInputValue<
            List<GetTopicMessageTransformAiInference>,
            List<Map<String, dynamic>>
          >(
            aiInferences,
            (value) =>
                pulumi.Input.encodeList<
                  GetTopicMessageTransformAiInference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'compressions':
          pulumi.Input.mapInputValue<
            List<GetTopicMessageTransformCompression>,
            List<Map<String, dynamic>>
          >(
            compressions,
            (value) =>
                pulumi.Input.encodeList<
                  GetTopicMessageTransformCompression,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'disabled': disabled,
      'javascriptUdfs':
          pulumi.Input.mapInputValue<
            List<GetTopicMessageTransformJavascriptUdf>,
            List<Map<String, dynamic>>
          >(
            javascriptUdfs,
            (value) =>
                pulumi.Input.encodeList<
                  GetTopicMessageTransformJavascriptUdf,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiInferences: pulumi.decodeInput(
        map['aiInferences'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTopicMessageTransformAiInference.fromMap,
        ),
      ),
      compressions: pulumi.decodeInput(
        map['compressions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTopicMessageTransformCompression.fromMap,
        ),
      ),
      disabled: pulumi.decodeInput(map['disabled'], pulumi.decodeBool),
      javascriptUdfs: pulumi.decodeInput(
        map['javascriptUdfs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTopicMessageTransformJavascriptUdf.fromMap,
        ),
      ),
    );
  }
}
