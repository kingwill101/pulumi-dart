// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_memory_indexed_key.dart';
import 'agentcore_memory_stream_delivery_resources.dart';
import 'agentcore_memory_timeouts.dart';

/// {@template pulumi_bedrock_agentcore_memory_agentcore_memory_args_doc}
/// The set of arguments for AgentcoreMemory.
/// {@endtemplate}
/// {@macro pulumi_bedrock_agentcore_memory_agentcore_memory_args_doc}
class const AgentcoreMemoryArgs({
  /// Description of the memory.
  final pulumi.Input<String?>? description,

  /// ARN of the KMS key used to encrypt the memory. If not provided, AWS managed encryption is used.
  final pulumi.Input<String?>? encryptionKeyArn,

  /// Number of days after which memory events expire. Must be a positive integer in the range of 7 to 365.
  required final pulumi.Input<int> eventExpiryDuration,

  /// Metadata keys to index for filtering. Up to 10 entries. Additional keys can be added in place; removing or changing an existing key forces a new resource to be created, because previously indexed keys cannot be removed. See `indexedKey` Block below.
  final pulumi.Input<List<AgentcoreMemoryIndexedKey>?>? indexedKeys,

  /// ARN of the IAM role that the memory service assumes to perform operations. Required when using custom memory strategies with model processing.
  final pulumi.Input<String?>? memoryExecutionRoleArn,

  /// Name of the memory.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration for streaming memory record data to external resources. See `streamDeliveryResources` Block below.
  final pulumi.Input<AgentcoreMemoryStreamDeliveryResources?>?
  streamDeliveryResources,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<AgentcoreMemoryTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'encryptionKeyArn': ?encryptionKeyArn,
      'eventExpiryDuration': eventExpiryDuration,
      'indexedKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreMemoryIndexedKey>,
            List<Map<String, dynamic>>
          >(
            indexedKeys,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreMemoryIndexedKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memoryExecutionRoleArn': ?memoryExecutionRoleArn,
      'name': ?name,
      'region': ?region,
      'streamDeliveryResources':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreMemoryStreamDeliveryResources,
            Map<String, dynamic>
          >(streamDeliveryResources, (value) => value.toMap()),
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreMemoryTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptionKeyArn: pulumi.decodeOptionalInput(
        map['encryptionKeyArn'],
        pulumi.decodeString,
      ),
      eventExpiryDuration: pulumi.decodeInput(
        map['eventExpiryDuration'],
        pulumi.decodeInt,
      ),
      indexedKeys: pulumi.decodeOptionalInput(
        map['indexedKeys'],
        (value) =>
            pulumi.decodeObjectList(value, AgentcoreMemoryIndexedKey.fromMap),
      ),
      memoryExecutionRoleArn: pulumi.decodeOptionalInput(
        map['memoryExecutionRoleArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      streamDeliveryResources: pulumi.decodeOptionalObjectInput(
        map['streamDeliveryResources'],
        AgentcoreMemoryStreamDeliveryResources.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentcoreMemoryTimeouts.fromMap,
      ),
    );
  }
}
