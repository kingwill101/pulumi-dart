// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties related to OpenAI Resource
class const OpenAIProfileResponse({
  /// Embedding Model Capacity
  final pulumi.Input<int?>? embeddingModelCapacity,

  /// Embedding Model Name
  final pulumi.Input<String?>? embeddingModelName,

  /// Embedding Model SKU Name
  final pulumi.Input<String?>? embeddingModelSkuName,

  /// Embedding Model Version
  final pulumi.Input<String?>? embeddingModelVersion,

  /// GPT Model Capacity
  final pulumi.Input<int?>? gptModelCapacity,

  /// GPT Model Name
  final pulumi.Input<String?>? gptModelName,

  /// GPT Model SKU Name
  final pulumi.Input<String?>? gptModelSkuName,

  /// GPT Model Version
  final pulumi.Input<String?>? gptModelVersion,

  /// Resource Id of OpenAI Resource
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'embeddingModelCapacity': ?embeddingModelCapacity,
      'embeddingModelName': ?embeddingModelName,
      'embeddingModelSkuName': ?embeddingModelSkuName,
      'embeddingModelVersion': ?embeddingModelVersion,
      'gptModelCapacity': ?gptModelCapacity,
      'gptModelName': ?gptModelName,
      'gptModelSkuName': ?gptModelSkuName,
      'gptModelVersion': ?gptModelVersion,
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      embeddingModelCapacity: pulumi.decodeOptionalInput(
        map['embeddingModelCapacity'],
        pulumi.decodeInt,
      ),
      embeddingModelName: pulumi.decodeOptionalInput(
        map['embeddingModelName'],
        pulumi.decodeString,
      ),
      embeddingModelSkuName: pulumi.decodeOptionalInput(
        map['embeddingModelSkuName'],
        pulumi.decodeString,
      ),
      embeddingModelVersion: pulumi.decodeOptionalInput(
        map['embeddingModelVersion'],
        pulumi.decodeString,
      ),
      gptModelCapacity: pulumi.decodeOptionalInput(
        map['gptModelCapacity'],
        pulumi.decodeInt,
      ),
      gptModelName: pulumi.decodeOptionalInput(
        map['gptModelName'],
        pulumi.decodeString,
      ),
      gptModelSkuName: pulumi.decodeOptionalInput(
        map['gptModelSkuName'],
        pulumi.decodeString,
      ),
      gptModelVersion: pulumi.decodeOptionalInput(
        map['gptModelVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
