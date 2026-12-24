// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'consumer_response_metastore_v1alpha.dart';

/// Network configuration for the Dataproc Metastore service.
class const NetworkConfigResponseMetastoreV1alpha({
  /// Immutable. The consumer-side network configuration for the Dataproc Metastore instance.
  required final pulumi.Input<List<ConsumerResponseMetastoreV1alpha>> consumers,

  /// Enables custom routes to be imported and exported for the Dataproc Metastore service's peered VPC network.
  required final pulumi.Input<bool> customRoutesEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumers':
          pulumi.Input.mapInputValue<
            List<ConsumerResponseMetastoreV1alpha>,
            List<Map<String, dynamic>>
          >(
            consumers,
            (value) =>
                pulumi.Input.encodeList<
                  ConsumerResponseMetastoreV1alpha,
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
          ConsumerResponseMetastoreV1alpha.fromMap,
        ),
      ),
      customRoutesEnabled: pulumi.decodeInput(
        map['customRoutesEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
