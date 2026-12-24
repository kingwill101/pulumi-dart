// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'consumer_response.dart';

/// Network configuration for the Dataproc Metastore service.
class const NetworkConfigResponse({
  /// Immutable. The consumer-side network configuration for the Dataproc Metastore instance.
  required final pulumi.Input<List<ConsumerResponse>> consumers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumers':
          pulumi.Input.mapInputValue<
            List<ConsumerResponse>,
            List<Map<String, dynamic>>
          >(
            consumers,
            (value) =>
                pulumi.Input.encodeList<ConsumerResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumers: pulumi.decodeInput(
        map['consumers'],
        (value) => pulumi.decodeObjectList(value, ConsumerResponse.fromMap),
      ),
    );
  }
}
