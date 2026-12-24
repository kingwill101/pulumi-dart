// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'consumer_psc_config_response.dart';
import 'consumer_psc_connection_response.dart';
import 'producer_psc_config_response.dart';

/// Result data returned by getServiceConnectionMap.
class const GetServiceConnectionMapResult({
  /// The PSC configurations on consumer side.
  final List<ConsumerPscConfigResponse>? consumerPscConfigs,

  /// PSC connection details on consumer side.
  final List<ConsumerPscConnectionResponse>? consumerPscConnections,

  /// Time when the ServiceConnectionMap was created.
  final String? createTime,

  /// A description of this resource.
  final String? description,

  /// Optional. The etag is computed by the server, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding.
  final String? etag,

  /// The infrastructure used for connections between consumers/producers.
  final String? infrastructure,

  /// User-defined labels.
  final Map<String, String>? labels,

  /// Immutable. The name of a ServiceConnectionMap. Format: projects/{project}/locations/{location}/serviceConnectionMaps/{service_connection_map} See: https://google.aip.dev/122#fields-representing-resource-names
  final String? name,

  /// The PSC configurations on producer side.
  final List<ProducerPscConfigResponse>? producerPscConfigs,

  /// The service class identifier this ServiceConnectionMap is for. The user of ServiceConnectionMap create API needs to have networkconnecitivty.serviceclasses.use iam permission for the service class.
  final String? serviceClass,

  /// The service class uri this ServiceConnectionMap is for.
  final String? serviceClassUri,

  /// The token provided by the consumer. This token authenticates that the consumer can create a connecton within the specified project and network.
  final String? token,

  /// Time when the ServiceConnectionMap was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerPscConfigs': ?switch (consumerPscConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ConsumerPscConfigResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'consumerPscConnections': ?switch (consumerPscConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ConsumerPscConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createTime': ?createTime,
      'description': ?description,
      'etag': ?etag,
      'infrastructure': ?infrastructure,
      'labels': ?labels,
      'name': ?name,
      'producerPscConfigs': ?switch (producerPscConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ProducerPscConfigResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serviceClass': ?serviceClass,
      'serviceClassUri': ?serviceClassUri,
      'token': ?token,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerPscConfigs: pulumi.decodeOptional(
        map['consumerPscConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, ConsumerPscConfigResponse.fromMap),
      ),
      consumerPscConnections: pulumi.decodeOptional(
        map['consumerPscConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          ConsumerPscConnectionResponse.fromMap,
        ),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      infrastructure: pulumi.decodeOptional(
        map['infrastructure'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      producerPscConfigs: pulumi.decodeOptional(
        map['producerPscConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, ProducerPscConfigResponse.fromMap),
      ),
      serviceClass: pulumi.decodeOptional(
        map['serviceClass'],
        pulumi.decodeString,
      ),
      serviceClassUri: pulumi.decodeOptional(
        map['serviceClassUri'],
        pulumi.decodeString,
      ),
      token: pulumi.decodeOptional(map['token'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
