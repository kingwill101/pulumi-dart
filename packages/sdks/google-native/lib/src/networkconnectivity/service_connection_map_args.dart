// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'consumer_psc_config.dart';
import 'producer_psc_config.dart';

/// {@template pulumi_networkconnectivity_v1_service_connection_map_args_doc}
/// The set of arguments for ServiceConnectionMap.
/// {@endtemplate}
/// {@macro pulumi_networkconnectivity_v1_service_connection_map_args_doc}
class const ServiceConnectionMapArgs({
  /// The PSC configurations on consumer side.
  final pulumi.Input<List<ConsumerPscConfig>?>? consumerPscConfigs,

  /// A description of this resource.
  final pulumi.Input<String?>? description,

  /// Optional. The etag is computed by the server, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding.
  final pulumi.Input<String?>? etag,

  /// User-defined labels.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Immutable. The name of a ServiceConnectionMap. Format: projects/{project}/locations/{location}/serviceConnectionMaps/{service_connection_map} See: https://google.aip.dev/122#fields-representing-resource-names
  final pulumi.Input<String?>? name,

  /// The PSC configurations on producer side.
  final pulumi.Input<List<ProducerPscConfig>?>? producerPscConfigs,
  final pulumi.Input<String?>? project,

  /// Optional. An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// The service class identifier this ServiceConnectionMap is for. The user of ServiceConnectionMap create API needs to have networkconnecitivty.serviceclasses.use iam permission for the service class.
  final pulumi.Input<String?>? serviceClass,

  /// Optional. Resource ID (i.e. 'foo' in '[...]/projects/p/locations/l/serviceConnectionMaps/foo') See https://google.aip.dev/122#resource-id-segments Unique per location. If one is not provided, one will be generated.
  final pulumi.Input<String?>? serviceConnectionMapId,

  /// The token provided by the consumer. This token authenticates that the consumer can create a connecton within the specified project and network.
  final pulumi.Input<String?>? token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerPscConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConsumerPscConfig>,
            List<Map<String, dynamic>>
          >(
            consumerPscConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ConsumerPscConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'etag': ?etag,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'producerPscConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProducerPscConfig>,
            List<Map<String, dynamic>>
          >(
            producerPscConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ProducerPscConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'requestId': ?requestId,
      'serviceClass': ?serviceClass,
      'serviceConnectionMapId': ?serviceConnectionMapId,
      'token': ?token,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerPscConfigs: pulumi.decodeOptionalInput(
        map['consumerPscConfigs'],
        (value) => pulumi.decodeObjectList(value, ConsumerPscConfig.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      producerPscConfigs: pulumi.decodeOptionalInput(
        map['producerPscConfigs'],
        (value) => pulumi.decodeObjectList(value, ProducerPscConfig.fromMap),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      serviceClass: pulumi.decodeOptionalInput(
        map['serviceClass'],
        pulumi.decodeString,
      ),
      serviceConnectionMapId: pulumi.decodeOptionalInput(
        map['serviceConnectionMapId'],
        pulumi.decodeString,
      ),
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
    );
  }
}
