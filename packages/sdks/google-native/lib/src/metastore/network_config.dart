// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'consumer.dart';

/// Network configuration for the Dataproc Metastore service.
class const NetworkConfig({
  /// Immutable. The consumer-side network configuration for the Dataproc Metastore instance.
  final pulumi.Input<List<Consumer>?>? consumers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumers':
          ?pulumi.Input.mapOptionalInputValue<
            List<Consumer>,
            List<Map<String, dynamic>>
          >(
            consumers,
            (value) => pulumi.Input.encodeList<Consumer, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumers: pulumi.decodeOptionalInput(
        map['consumers'],
        (value) => pulumi.decodeObjectList(value, Consumer.fromMap),
      ),
    );
  }
}
