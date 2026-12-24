// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'messaging_options_response.dart';
import 'schema_response.dart';
import 'selected_resource_response.dart';
import 'stream_source_addresses_response.dart';
import 'system_data_response.dart';

/// Pending flow object
class const PendingFlowResponse({
  /// The connection associated with this flow
  final pulumi.Input<SelectedResourceResponse?>? connection,

  /// Connection ID of the pending flow.
  required final pulumi.Input<String> connectionId,

  /// The URI to the customer managed key for this flow
  final pulumi.Input<String?>? customerManagedKeyVaultUri,

  /// Transfer Storage Blobs or Tables
  final pulumi.Input<String?>? dataType,

  /// The destination endpoint ports of the stream
  final pulumi.Input<List<double>?>? destinationEndpointPorts,

  /// The destination endpoints of the stream
  final pulumi.Input<List<String>?>? destinationEndpoints,

  /// Dataflow GUID associated with this flow
  required final pulumi.Input<String> flowId,

  /// The flow type for this flow
  final pulumi.Input<String?>? flowType,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  required final pulumi.Input<String> id,

  /// AME, PME, or TORUS only! AKV Chain Containing SAS Token
  final pulumi.Input<String?>? keyVaultUri,

  /// Link status of the current flow
  required final pulumi.Input<String> linkStatus,

  /// Resource ID of the linked flow
  required final pulumi.Input<String> linkedFlowId,

  /// The geo-location where the resource lives
  required final pulumi.Input<String> location,

  /// The messaging options for this flow
  final pulumi.Input<MessagingOptionsResponse?>? messagingOptions,

  /// The name of the resource
  required final pulumi.Input<String> name,

  /// The passphrase used for SRT streams
  final pulumi.Input<String?>? passphrase,

  /// The policies for this flow
  final pulumi.Input<List<String>?>? policies,

  /// Provisioning state of the flow
  required final pulumi.Input<String> provisioningState,

  /// The selected schema for this flow
  final pulumi.Input<SchemaResponse?>? schema,

  /// Service Bus Queue ID
  final pulumi.Input<String?>? serviceBusQueueId,

  /// The source IP address and CIDR ranges of the stream
  final pulumi.Input<StreamSourceAddressesResponse?>? sourceAddresses,

  /// Status of the current flow
  final pulumi.Input<String?>? status,

  /// Storage Account ID
  final pulumi.Input<String?>? storageAccountId,

  /// Storage Account
  final pulumi.Input<String?>? storageAccountName,

  /// Storage Container Name
  final pulumi.Input<String?>? storageContainerName,

  /// The flow stream identifier
  final pulumi.Input<String?>? streamId,

  /// The latency of the stream in milliseconds
  final pulumi.Input<double?>? streamLatency,

  /// The protocol of the stream
  final pulumi.Input<String?>? streamProtocol,

  /// Subscription ID of the pending flow.
  required final pulumi.Input<String> subscriptionId,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connection':
          ?pulumi.Input.mapOptionalInputValue<
            SelectedResourceResponse,
            Map<String, dynamic>
          >(connection, (value) => value.toMap()),
      'connectionId': connectionId,
      'customerManagedKeyVaultUri': ?customerManagedKeyVaultUri,
      'dataType': ?dataType,
      'destinationEndpointPorts': ?destinationEndpointPorts,
      'destinationEndpoints': ?destinationEndpoints,
      'flowId': flowId,
      'flowType': ?flowType,
      'id': id,
      'keyVaultUri': ?keyVaultUri,
      'linkStatus': linkStatus,
      'linkedFlowId': linkedFlowId,
      'location': location,
      'messagingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            MessagingOptionsResponse,
            Map<String, dynamic>
          >(messagingOptions, (value) => value.toMap()),
      'name': name,
      'passphrase': ?passphrase,
      'policies': ?policies,
      'provisioningState': provisioningState,
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            SchemaResponse,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'serviceBusQueueId': ?serviceBusQueueId,
      'sourceAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceAddressesResponse,
            Map<String, dynamic>
          >(sourceAddresses, (value) => value.toMap()),
      'status': ?status,
      'storageAccountId': ?storageAccountId,
      'storageAccountName': ?storageAccountName,
      'storageContainerName': ?storageContainerName,
      'streamId': ?streamId,
      'streamLatency': ?streamLatency,
      'streamProtocol': ?streamProtocol,
      'subscriptionId': subscriptionId,
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connection: pulumi.decodeOptionalObjectInput(
        map['connection'],
        SelectedResourceResponse.fromMap,
      ),
      connectionId: pulumi.decodeInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      customerManagedKeyVaultUri: pulumi.decodeOptionalInput(
        map['customerManagedKeyVaultUri'],
        pulumi.decodeString,
      ),
      dataType: pulumi.decodeOptionalInput(
        map['dataType'],
        pulumi.decodeString,
      ),
      destinationEndpointPorts: pulumi.decodeOptionalInput(
        map['destinationEndpointPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
      destinationEndpoints: pulumi.decodeOptionalInput(
        map['destinationEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      flowId: pulumi.decodeInput(map['flowId'], pulumi.decodeString),
      flowType: pulumi.decodeOptionalInput(
        map['flowType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      keyVaultUri: pulumi.decodeOptionalInput(
        map['keyVaultUri'],
        pulumi.decodeString,
      ),
      linkStatus: pulumi.decodeInput(map['linkStatus'], pulumi.decodeString),
      linkedFlowId: pulumi.decodeInput(
        map['linkedFlowId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      messagingOptions: pulumi.decodeOptionalObjectInput(
        map['messagingOptions'],
        MessagingOptionsResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      passphrase: pulumi.decodeOptionalInput(
        map['passphrase'],
        pulumi.decodeString,
      ),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeOptionalObjectInput(
        map['schema'],
        SchemaResponse.fromMap,
      ),
      serviceBusQueueId: pulumi.decodeOptionalInput(
        map['serviceBusQueueId'],
        pulumi.decodeString,
      ),
      sourceAddresses: pulumi.decodeOptionalObjectInput(
        map['sourceAddresses'],
        StreamSourceAddressesResponse.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptionalInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      storageContainerName: pulumi.decodeOptionalInput(
        map['storageContainerName'],
        pulumi.decodeString,
      ),
      streamId: pulumi.decodeOptionalInput(
        map['streamId'],
        pulumi.decodeString,
      ),
      streamLatency: pulumi.decodeOptionalInput(
        map['streamLatency'],
        pulumi.decodeNumber,
      ),
      streamProtocol: pulumi.decodeOptionalInput(
        map['streamProtocol'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
