// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_cosmos_dbsql_api_properties_response.dart';
import 'routing_event_hub_properties_response.dart';
import 'routing_service_bus_queue_endpoint_properties_response.dart';
import 'routing_service_bus_topic_endpoint_properties_response.dart';
import 'routing_storage_container_properties_response.dart';

/// The properties related to the custom endpoints to which your IoT hub routes messages based on the routing rules. A maximum of 10 custom endpoints are allowed across all endpoint types for paid hubs and only 1 custom endpoint is allowed across all endpoint types for free hubs.
class const RoutingEndpointsResponse({
  /// The list of Cosmos DB container endpoints that IoT hub routes messages to, based on the routing rules.
  final pulumi.Input<List<RoutingCosmosDBSqlApiPropertiesResponse>?>?
  cosmosDBSqlContainers,

  /// The list of Event Hubs endpoints that IoT hub routes messages to, based on the routing rules. This list does not include the built-in Event Hubs endpoint.
  final pulumi.Input<List<RoutingEventHubPropertiesResponse>?>? eventHubs,

  /// The list of Service Bus queue endpoints that IoT hub routes the messages to, based on the routing rules.
  final pulumi.Input<List<RoutingServiceBusQueueEndpointPropertiesResponse>?>?
  serviceBusQueues,

  /// The list of Service Bus topic endpoints that the IoT hub routes the messages to, based on the routing rules.
  final pulumi.Input<List<RoutingServiceBusTopicEndpointPropertiesResponse>?>?
  serviceBusTopics,

  /// The list of storage container endpoints that IoT hub routes messages to, based on the routing rules.
  final pulumi.Input<List<RoutingStorageContainerPropertiesResponse>?>?
  storageContainers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cosmosDBSqlContainers':
          ?pulumi.Input.mapOptionalInputValue<
            List<RoutingCosmosDBSqlApiPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            cosmosDBSqlContainers,
            (value) =>
                pulumi.Input.encodeList<
                  RoutingCosmosDBSqlApiPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'eventHubs':
          ?pulumi.Input.mapOptionalInputValue<
            List<RoutingEventHubPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            eventHubs,
            (value) =>
                pulumi.Input.encodeList<
                  RoutingEventHubPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceBusQueues':
          ?pulumi.Input.mapOptionalInputValue<
            List<RoutingServiceBusQueueEndpointPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            serviceBusQueues,
            (value) =>
                pulumi.Input.encodeList<
                  RoutingServiceBusQueueEndpointPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceBusTopics':
          ?pulumi.Input.mapOptionalInputValue<
            List<RoutingServiceBusTopicEndpointPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            serviceBusTopics,
            (value) =>
                pulumi.Input.encodeList<
                  RoutingServiceBusTopicEndpointPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageContainers':
          ?pulumi.Input.mapOptionalInputValue<
            List<RoutingStorageContainerPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            storageContainers,
            (value) =>
                pulumi.Input.encodeList<
                  RoutingStorageContainerPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cosmosDBSqlContainers: pulumi.decodeOptionalInput(
        map['cosmosDBSqlContainers'],
        (value) => pulumi.decodeObjectList(
          value,
          RoutingCosmosDBSqlApiPropertiesResponse.fromMap,
        ),
      ),
      eventHubs: pulumi.decodeOptionalInput(
        map['eventHubs'],
        (value) => pulumi.decodeObjectList(
          value,
          RoutingEventHubPropertiesResponse.fromMap,
        ),
      ),
      serviceBusQueues: pulumi.decodeOptionalInput(
        map['serviceBusQueues'],
        (value) => pulumi.decodeObjectList(
          value,
          RoutingServiceBusQueueEndpointPropertiesResponse.fromMap,
        ),
      ),
      serviceBusTopics: pulumi.decodeOptionalInput(
        map['serviceBusTopics'],
        (value) => pulumi.decodeObjectList(
          value,
          RoutingServiceBusTopicEndpointPropertiesResponse.fromMap,
        ),
      ),
      storageContainers: pulumi.decodeOptionalInput(
        map['storageContainers'],
        (value) => pulumi.decodeObjectList(
          value,
          RoutingStorageContainerPropertiesResponse.fromMap,
        ),
      ),
    );
  }
}
