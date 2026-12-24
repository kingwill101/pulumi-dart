// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'example_message_chunk.dart';

class const ExampleMessage({
  /// Content of the message as a series of chunks.
  /// Structure is documented below.
  final pulumi.Input<List<ExampleMessageChunk>?>? chunks,

  /// The role within the conversation, e.g., user, agent.
  final pulumi.Input<String?>? role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chunks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExampleMessageChunk>,
            List<Map<String, dynamic>>
          >(
            chunks,
            (value) =>
                pulumi.Input.encodeList<
                  ExampleMessageChunk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'role': ?role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chunks: pulumi.decodeOptionalInput(
        map['chunks'],
        (value) => pulumi.decodeObjectList(value, ExampleMessageChunk.fromMap),
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
    );
  }
}
