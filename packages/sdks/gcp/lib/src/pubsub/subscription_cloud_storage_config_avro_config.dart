// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SubscriptionCloudStorageConfigAvroConfig({
  /// When true, the output Cloud Storage file will be serialized using the topic schema, if it exists.
  final pulumi.Input<bool?>? useTopicSchema,

  /// When true, write the subscription name, messageId, publishTime, attributes, and orderingKey as additional fields in the output.
  final pulumi.Input<bool?>? writeMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'useTopicSchema': ?useTopicSchema,
      'writeMetadata': ?writeMetadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      useTopicSchema: pulumi.decodeOptionalInput(
        map['useTopicSchema'],
        pulumi.decodeBool,
      ),
      writeMetadata: pulumi.decodeOptionalInput(
        map['writeMetadata'],
        pulumi.decodeBool,
      ),
    );
  }
}
