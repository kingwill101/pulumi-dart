// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'consumer_metastore_v1beta.dart';

/// Network configuration for the Dataproc Metastore service.
class const NetworkConfigMetastoreV1beta({
  /// Immutable. The consumer-side network configuration for the Dataproc Metastore instance.
  final pulumi.Input<List<ConsumerMetastoreV1beta>?>? consumers,

  /// Enables custom routes to be imported and exported for the Dataproc Metastore service's peered VPC network.
  final pulumi.Input<bool?>? customRoutesEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConsumerMetastoreV1beta>,
            List<Map<String, dynamic>>
          >(
            consumers,
            (value) =>
                pulumi.Input.encodeList<
                  ConsumerMetastoreV1beta,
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
            pulumi.decodeObjectList(value, ConsumerMetastoreV1beta.fromMap),
      ),
      customRoutesEnabled: pulumi.decodeOptionalInput(
        map['customRoutesEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
