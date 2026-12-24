// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For a large document, sharding may be performed to produce several document shards. Each document shard contains this field to detail which shard it is.
class const GoogleCloudDocumentaiV1DocumentShardInfo({
  /// Total number of shards.
  final pulumi.Input<String?>? shardCount,

  /// The 0-based index of this shard.
  final pulumi.Input<String?>? shardIndex,

  /// The index of the first character in Document.text in the overall document global text.
  final pulumi.Input<String?>? textOffset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'shardCount': ?shardCount,
      'shardIndex': ?shardIndex,
      'textOffset': ?textOffset,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      shardCount: pulumi.decodeOptionalInput(
        map['shardCount'],
        pulumi.decodeString,
      ),
      shardIndex: pulumi.decodeOptionalInput(
        map['shardIndex'],
        pulumi.decodeString,
      ),
      textOffset: pulumi.decodeOptionalInput(
        map['textOffset'],
        pulumi.decodeString,
      ),
    );
  }
}
