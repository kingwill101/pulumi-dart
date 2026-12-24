// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compression.dart';

/// The properties that are associated with an input containing reference data.
class const ReferenceInputProperties({
  /// Describes how input data is compressed
  final pulumi.Input<Compression?>? compression,

  /// Describes an input data source that contains reference data. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? datasource,

  /// partitionKey Describes a key in the input data which is used for partitioning the input data
  final pulumi.Input<String?>? partitionKey,

  /// Describes how data from an input is serialized or how data is serialized when written to an output. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? serialization,

  /// Indicates whether the input is a source of reference data or stream data. Required on PUT (CreateOrReplace) requests.
  /// Expected value is 'Reference'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compression':
          ?pulumi.Input.mapOptionalInputValue<
            Compression,
            Map<String, dynamic>
          >(compression, (value) => value.toMap()),
      'datasource': ?datasource,
      'partitionKey': ?partitionKey,
      'serialization': ?serialization,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compression: pulumi.decodeOptionalObjectInput(
        map['compression'],
        Compression.fromMap,
      ),
      datasource: pulumi.decodeOptionalInput(
        map['datasource'],
        (value) => value,
      ),
      partitionKey: pulumi.decodeOptionalInput(
        map['partitionKey'],
        pulumi.decodeString,
      ),
      serialization: pulumi.decodeOptionalInput(
        map['serialization'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
