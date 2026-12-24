// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_metastore_service_network_config_consumer.dart';

class const GetMetastoreServiceNetworkConfig({
  /// The consumer-side network configuration for the Dataproc Metastore instance.
  required final pulumi.Input<List<GetMetastoreServiceNetworkConfigConsumer>>
  consumers,

  /// Enables custom routes to be imported and exported for the Dataproc Metastore service's peered VPC network.
  required final pulumi.Input<bool> customRoutesEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumers':
          pulumi.Input.mapInputValue<
            List<GetMetastoreServiceNetworkConfigConsumer>,
            List<Map<String, dynamic>>
          >(
            consumers,
            (value) =>
                pulumi.Input.encodeList<
                  GetMetastoreServiceNetworkConfigConsumer,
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
          GetMetastoreServiceNetworkConfigConsumer.fromMap,
        ),
      ),
      customRoutesEnabled: pulumi.decodeInput(
        map['customRoutesEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
