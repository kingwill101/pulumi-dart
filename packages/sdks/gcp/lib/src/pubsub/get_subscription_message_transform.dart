// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_subscription_message_transform_ai_inference.dart';
import 'get_subscription_message_transform_compression.dart';
import 'get_subscription_message_transform_javascript_udf.dart';

class const GetSubscriptionMessageTransform({
  /// AI Inference. Specifies the Vertex AI endpoint that inference
  /// requests built from the Pub/Sub message data and provided parameters will
  /// be sent to.
  required final pulumi.Input<List<GetSubscriptionMessageTransformAiInference>>
  aiInferences,

  /// Compression/Decompression. Configuration for compressing/decompressing
  /// message data using a user-specified compression algorithm.
  required final pulumi.Input<List<GetSubscriptionMessageTransformCompression>>
  compressions,

  /// Controls whether or not to use this transform. If not set or 'false',
  /// the transform will be applied to messages. Default: 'true'.
  required final pulumi.Input<bool> disabled,

  /// Javascript User Defined Function. If multiple Javascript UDFs are specified on a resource,
  /// each one must have a unique 'function_name'.
  required final pulumi.Input<
    List<GetSubscriptionMessageTransformJavascriptUdf>
  >
  javascriptUdfs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiInferences':
          pulumi.Input.mapInputValue<
            List<GetSubscriptionMessageTransformAiInference>,
            List<Map<String, dynamic>>
          >(
            aiInferences,
            (value) =>
                pulumi.Input.encodeList<
                  GetSubscriptionMessageTransformAiInference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'compressions':
          pulumi.Input.mapInputValue<
            List<GetSubscriptionMessageTransformCompression>,
            List<Map<String, dynamic>>
          >(
            compressions,
            (value) =>
                pulumi.Input.encodeList<
                  GetSubscriptionMessageTransformCompression,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'disabled': disabled,
      'javascriptUdfs':
          pulumi.Input.mapInputValue<
            List<GetSubscriptionMessageTransformJavascriptUdf>,
            List<Map<String, dynamic>>
          >(
            javascriptUdfs,
            (value) =>
                pulumi.Input.encodeList<
                  GetSubscriptionMessageTransformJavascriptUdf,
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
          GetSubscriptionMessageTransformAiInference.fromMap,
        ),
      ),
      compressions: pulumi.decodeInput(
        map['compressions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSubscriptionMessageTransformCompression.fromMap,
        ),
      ),
      disabled: pulumi.decodeInput(map['disabled'], pulumi.decodeBool),
      javascriptUdfs: pulumi.decodeInput(
        map['javascriptUdfs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSubscriptionMessageTransformJavascriptUdf.fromMap,
        ),
      ),
    );
  }
}
