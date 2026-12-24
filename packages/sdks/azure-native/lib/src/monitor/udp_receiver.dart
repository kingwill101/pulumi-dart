// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'json_array_mapper.dart';

/// Receiver using UDP as transport protocol.
class UdpReceiver {
  /// The encoding of the stream being received.
  final pulumi.Input<dynamic>? encoding;

  /// TCP endpoint definition. Example: 0.0.0.0:&lt;port&gt;.
  final pulumi.Input<String> endpoint;

  /// Json array mapper - allows this udp receiver to parse a value from a given source field as a json array, match a key to each parsed value and output the key-value map to a given output field.
  final pulumi.Input<JsonArrayMapper?>? jsonArrayMapper;

  /// Max read queue length.
  final pulumi.Input<int?>? readQueueLength;

  /// Creates a new [UdpReceiver].
  /// [encoding] The encoding of the stream being received.
  /// [endpoint] TCP endpoint definition. Example: 0.0.0.0:&lt;port&gt;.
  /// [jsonArrayMapper] Json array mapper - allows this udp receiver to parse a value from a given source field as a json array, match a key to each parsed value and output the key-value map to a given output field.
  /// [readQueueLength] Max read queue length.
  new({
    pulumi.Input<dynamic>? encoding,
    required this.endpoint,
    this.jsonArrayMapper,
    pulumi.Input<int?>? readQueueLength,
  }) : encoding = encoding ?? pulumi.Input.fromValue('nop'),
       readQueueLength = readQueueLength ?? pulumi.Input.fromValue(1000);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encoding': ?encoding,
      'endpoint': endpoint,
      'jsonArrayMapper':
          ?pulumi.Input.mapOptionalInputValue<
            JsonArrayMapper,
            Map<String, dynamic>
          >(jsonArrayMapper, (value) => value.toMap()),
      'readQueueLength': ?readQueueLength,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encoding: pulumi.decodeOptionalInput(map['encoding'], (value) => value),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      jsonArrayMapper: pulumi.decodeOptionalObjectInput(
        map['jsonArrayMapper'],
        JsonArrayMapper.fromMap,
      ),
      readQueueLength: pulumi.decodeOptionalInput(
        map['readQueueLength'],
        pulumi.decodeInt,
      ),
    );
  }
}
