// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getModel.
class const GetModelResult({
  /// Customizations that the model supports.
  final List<String>? customizationsSupporteds,
  final String? id,

  /// Inference types that the model supports.
  final List<String>? inferenceTypesSupporteds,

  /// Input modalities that the model supports.
  final List<String>? inputModalities,

  /// Model ARN.
  final String? modelArn,
  final String? modelId,

  /// Model name.
  final String? modelName,

  /// Output modalities that the model supports.
  final List<String>? outputModalities,

  /// Model provider name.
  final String? providerName,
  final String? region,

  /// Whether the model supports streaming.
  final bool? responseStreamingSupported,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customizationsSupporteds': ?customizationsSupporteds,
      'id': ?id,
      'inferenceTypesSupporteds': ?inferenceTypesSupporteds,
      'inputModalities': ?inputModalities,
      'modelArn': ?modelArn,
      'modelId': ?modelId,
      'modelName': ?modelName,
      'outputModalities': ?outputModalities,
      'providerName': ?providerName,
      'region': ?region,
      'responseStreamingSupported': ?responseStreamingSupported,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customizationsSupporteds: pulumi.decodeOptional(
        map['customizationsSupporteds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inferenceTypesSupporteds: pulumi.decodeOptional(
        map['inferenceTypesSupporteds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inputModalities: pulumi.decodeOptional(
        map['inputModalities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      modelArn: pulumi.decodeOptional(map['modelArn'], pulumi.decodeString),
      modelId: pulumi.decodeOptional(map['modelId'], pulumi.decodeString),
      modelName: pulumi.decodeOptional(map['modelName'], pulumi.decodeString),
      outputModalities: pulumi.decodeOptional(
        map['outputModalities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      providerName: pulumi.decodeOptional(
        map['providerName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      responseStreamingSupported: pulumi.decodeOptional(
        map['responseStreamingSupported'],
        pulumi.decodeBool,
      ),
    );
  }
}
