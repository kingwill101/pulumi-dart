// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_message_transform_ai_inference.dart';
import 'subscription_message_transform_compression.dart';
import 'subscription_message_transform_javascript_udf.dart';

class const SubscriptionMessageTransform({
  /// AI Inference. Specifies the Vertex AI endpoint that inference
  /// requests built from the Pub/Sub message data and provided parameters will
  /// be sent to.
  /// Structure is documented below.
  final pulumi.Input<SubscriptionMessageTransformAiInference?>? aiInference,

  /// Compression/Decompression. Configuration for compressing/decompressing
  /// message data using a user-specified compression algorithm.
  /// Structure is documented below.
  final pulumi.Input<SubscriptionMessageTransformCompression?>? compression,

  /// Controls whether or not to use this transform. If not set or `false`,
  /// the transform will be applied to messages. Default: `true`.
  final pulumi.Input<bool?>? disabled,

  /// Javascript User Defined Function. If multiple Javascript UDFs are specified on a resource,
  /// each one must have a unique `functionName`.
  /// Structure is documented below.
  final pulumi.Input<SubscriptionMessageTransformJavascriptUdf?>? javascriptUdf,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiInference':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionMessageTransformAiInference,
            Map<String, dynamic>
          >(aiInference, (value) => value.toMap()),
      'compression':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionMessageTransformCompression,
            Map<String, dynamic>
          >(compression, (value) => value.toMap()),
      'disabled': ?disabled,
      'javascriptUdf':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionMessageTransformJavascriptUdf,
            Map<String, dynamic>
          >(javascriptUdf, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiInference: pulumi.decodeOptionalObjectInput(
        map['aiInference'],
        SubscriptionMessageTransformAiInference.fromMap,
      ),
      compression: pulumi.decodeOptionalObjectInput(
        map['compression'],
        SubscriptionMessageTransformCompression.fromMap,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      javascriptUdf: pulumi.decodeOptionalObjectInput(
        map['javascriptUdf'],
        SubscriptionMessageTransformJavascriptUdf.fromMap,
      ),
    );
  }
}
