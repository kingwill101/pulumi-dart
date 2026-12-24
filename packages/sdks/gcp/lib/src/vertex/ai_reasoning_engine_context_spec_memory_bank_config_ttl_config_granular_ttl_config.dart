// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineContextSpecMemoryBankConfigTtlConfigGranularTtlConfig({
  /// The TTL duration for memories uploaded via CreateMemory.
  final pulumi.Input<String?>? createTtl,

  /// The TTL duration for memories newly generated via GenerateMemories.
  final pulumi.Input<String?>? generateCreatedTtl,

  /// The TTL duration for memories updated via GenerateMemories.
  final pulumi.Input<String?>? generateUpdatedTtl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTtl': ?createTtl,
      'generateCreatedTtl': ?generateCreatedTtl,
      'generateUpdatedTtl': ?generateUpdatedTtl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTtl: pulumi.decodeOptionalInput(
        map['createTtl'],
        pulumi.decodeString,
      ),
      generateCreatedTtl: pulumi.decodeOptionalInput(
        map['generateCreatedTtl'],
        pulumi.decodeString,
      ),
      generateUpdatedTtl: pulumi.decodeOptionalInput(
        map['generateUpdatedTtl'],
        pulumi.decodeString,
      ),
    );
  }
}
