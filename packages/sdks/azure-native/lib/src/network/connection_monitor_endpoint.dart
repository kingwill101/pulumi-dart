// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_monitor_endpoint_filter.dart';
import 'connection_monitor_endpoint_location_details.dart';
import 'connection_monitor_endpoint_scope.dart';

/// Describes the connection monitor endpoint.
class const ConnectionMonitorEndpoint({
  /// Address of the connection monitor endpoint. Supported for AzureVM, ExternalAddress, ArcMachine, MMAWorkspaceMachine endpoint type.
  final pulumi.Input<String?>? address,

  /// Test coverage for the endpoint.
  final pulumi.Input<dynamic>? coverageLevel,

  /// Filter field is getting deprecated and should not be used. Instead use Include/Exclude scope fields for it.
  final pulumi.Input<ConnectionMonitorEndpointFilter?>? filter,

  /// Location details is optional and only being used for 'AzureArcNetwork' type endpoints, which contains region details.
  final pulumi.Input<ConnectionMonitorEndpointLocationDetails?>?
  locationDetails,

  /// The name of the connection monitor endpoint.
  required final pulumi.Input<String> name,

  /// Resource ID of the connection monitor endpoint are supported for AzureVM, AzureVMSS, AzureVNet, AzureSubnet, MMAWorkspaceMachine, MMAWorkspaceNetwork, AzureArcVM endpoint type.
  final pulumi.Input<String?>? resourceId,

  /// Endpoint scope defines which target resource to monitor in case of compound resource endpoints like VMSS, AzureSubnet, AzureVNet, MMAWorkspaceNetwork, AzureArcNetwork.
  final pulumi.Input<ConnectionMonitorEndpointScope?>? scope,

  /// Subscription ID for connection monitor endpoint. It's an optional parameter which is being used for 'AzureArcNetwork' type endpoint.
  final pulumi.Input<String?>? subscriptionId,

  /// The endpoint type.
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'coverageLevel': ?coverageLevel,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionMonitorEndpointFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'locationDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionMonitorEndpointLocationDetails,
            Map<String, dynamic>
          >(locationDetails, (value) => value.toMap()),
      'name': name,
      'resourceId': ?resourceId,
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionMonitorEndpointScope,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
      'subscriptionId': ?subscriptionId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      coverageLevel: pulumi.decodeOptionalInput(
        map['coverageLevel'],
        (value) => value,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        ConnectionMonitorEndpointFilter.fromMap,
      ),
      locationDetails: pulumi.decodeOptionalObjectInput(
        map['locationDetails'],
        ConnectionMonitorEndpointLocationDetails.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalObjectInput(
        map['scope'],
        ConnectionMonitorEndpointScope.fromMap,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
