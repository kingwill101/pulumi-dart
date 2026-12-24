// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'consumer_response_metastore_v1beta.dart';

/// Network configuration for the Dataproc Metastore service.
class const NetworkConfigResponseMetastoreV1beta({
  /// Immutable. The consumer-side network configuration for the Dataproc Metastore instance.
  required final pulumi.Input<List<ConsumerResponseMetastoreV1beta>> consumers,

  /// Enables custom routes to be imported and exported for the Dataproc Metastore service's peered VPC network.
  required final pulumi.Input<bool> customRoutesEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumers':
          pulumi.Input.mapInputValue<
            List<ConsumerResponseMetastoreV1beta>,
            List<Map<String, dynamic>>
          >(
            consumers,
            (value) =>
                pulumi.Input.encodeList<
                  ConsumerResponseMetastoreV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customRoutesEnabled': customRoutesEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumers: pulumi.decodeInput(
        map['consumers'],
        (value) => pulumi.decodeObjectList(
          value,
          ConsumerResponseMetastoreV1beta.fromMap,
        ),
      ),
      customRoutesEnabled: pulumi.decodeInput(
        map['customRoutesEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
