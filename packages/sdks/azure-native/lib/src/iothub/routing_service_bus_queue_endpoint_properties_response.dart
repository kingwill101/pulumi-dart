// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_identity_response.dart';

/// The properties related to service bus queue endpoint types.
class const RoutingServiceBusQueueEndpointPropertiesResponse({
  /// Method used to authenticate against the service bus queue endpoint
  final pulumi.Input<String?>? authenticationType,

  /// The connection string of the service bus queue endpoint.
  final pulumi.Input<String?>? connectionString,

  /// The url of the service bus queue endpoint. It must include the protocol sb://
  final pulumi.Input<String?>? endpointUri,

  /// Queue name on the service bus namespace
  final pulumi.Input<String?>? entityPath,

  /// Id of the service bus queue endpoint
  final pulumi.Input<String?>? id,

  /// Managed identity properties of routing service bus queue endpoint.
  final pulumi.Input<ManagedIdentityResponse?>? identity,

  /// The name that identifies this endpoint. The name can only include alphanumeric characters, periods, underscores, hyphens and has a maximum length of 64 characters. The following names are reserved:  events, fileNotifications, $default. Endpoint names must be unique across endpoint types. The name need not be the same as the actual queue name.
  required final pulumi.Input<String> name,

  /// The name of the resource group of the service bus queue endpoint.
  final pulumi.Input<String?>? resourceGroup,

  /// The subscription identifier of the service bus queue endpoint.
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': ?authenticationType,
      'connectionString': ?connectionString,
      'endpointUri': ?endpointUri,
      'entityPath': ?entityPath,
      'id': ?id,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'name': name,
      'resourceGroup': ?resourceGroup,
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      endpointUri: pulumi.decodeOptionalInput(
        map['endpointUri'],
        pulumi.decodeString,
      ),
      entityPath: pulumi.decodeOptionalInput(
        map['entityPath'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedIdentityResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
