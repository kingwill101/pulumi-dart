// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metastore_service_network_config_consumer.dart';

class const MetastoreServiceNetworkConfig({
  /// The consumer-side network configuration for the Dataproc Metastore instance.
  /// Structure is documented below.
  required final pulumi.Input<List<MetastoreServiceNetworkConfigConsumer>>
  consumers,

  /// (Optional, Beta)
  /// Enables custom routes to be imported and exported for the Dataproc Metastore service's peered VPC network.
  final pulumi.Input<bool?>? customRoutesEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumers':
          pulumi.Input.mapInputValue<
            List<MetastoreServiceNetworkConfigConsumer>,
            List<Map<String, dynamic>>
          >(
            consumers,
            (value) =>
                pulumi.Input.encodeList<
                  MetastoreServiceNetworkConfigConsumer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customRoutesEnabled': ?customRoutesEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumers: pulumi.decodeInput(
        map['consumers'],
        (value) => pulumi.decodeObjectList(
          value,
          MetastoreServiceNetworkConfigConsumer.fromMap,
        ),
      ),
      customRoutesEnabled: pulumi.decodeOptionalInput(
        map['customRoutesEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
