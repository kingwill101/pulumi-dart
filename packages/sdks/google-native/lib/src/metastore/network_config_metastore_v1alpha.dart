// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'consumer_metastore_v1alpha.dart';

/// Network configuration for the Dataproc Metastore service.
class const NetworkConfigMetastoreV1alpha({
  /// Immutable. The consumer-side network configuration for the Dataproc Metastore instance.
  final pulumi.Input<List<ConsumerMetastoreV1alpha>?>? consumers,

  /// Enables custom routes to be imported and exported for the Dataproc Metastore service's peered VPC network.
  final pulumi.Input<bool?>? customRoutesEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConsumerMetastoreV1alpha>,
            List<Map<String, dynamic>>
          >(
            consumers,
            (value) =>
                pulumi.Input.encodeList<
                  ConsumerMetastoreV1alpha,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customRoutesEnabled': ?customRoutesEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumers: pulumi.decodeOptionalInput(
        map['consumers'],
        (value) =>
            pulumi.decodeObjectList(value, ConsumerMetastoreV1alpha.fromMap),
      ),
      customRoutesEnabled: pulumi.decodeOptionalInput(
        map['customRoutesEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
