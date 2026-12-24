// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_monitor_endpoint_filter_response.dart';
import 'connection_monitor_endpoint_location_details_response.dart';
import 'connection_monitor_endpoint_scope_response.dart';

/// Describes the connection monitor endpoint.
class const ConnectionMonitorEndpointResponse({
  /// Address of the connection monitor endpoint. Supported for AzureVM, ExternalAddress, ArcMachine, MMAWorkspaceMachine endpoint type.
  final pulumi.Input<String?>? address,

  /// Test coverage for the endpoint.
  final pulumi.Input<String?>? coverageLevel,

  /// Filter field is getting deprecated and should not be used. Instead use Include/Exclude scope fields for it.
  final pulumi.Input<ConnectionMonitorEndpointFilterResponse?>? filter,

  /// Location details is optional and only being used for 'AzureArcNetwork' type endpoints, which contains region details.
  final pulumi.Input<ConnectionMonitorEndpointLocationDetailsResponse?>?
  locationDetails,

  /// The name of the connection monitor endpoint.
  required final pulumi.Input<String> name,

  /// Resource ID of the connection monitor endpoint are supported for AzureVM, AzureVMSS, AzureVNet, AzureSubnet, MMAWorkspaceMachine, MMAWorkspaceNetwork, AzureArcVM endpoint type.
  final pulumi.Input<String?>? resourceId,

  /// Endpoint scope defines which target resource to monitor in case of compound resource endpoints like VMSS, AzureSubnet, AzureVNet, MMAWorkspaceNetwork, AzureArcNetwork.
  final pulumi.Input<ConnectionMonitorEndpointScopeResponse?>? scope,

  /// Subscription ID for connection monitor endpoint. It's an optional parameter which is being used for 'AzureArcNetwork' type endpoint.
  final pulumi.Input<String?>? subscriptionId,

  /// The endpoint type.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'coverageLevel': ?coverageLevel,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionMonitorEndpointFilterResponse,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'locationDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionMonitorEndpointLocationDetailsResponse,
            Map<String, dynamic>
          >(locationDetails, (value) => value.toMap()),
      'name': name,
      'resourceId': ?resourceId,
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionMonitorEndpointScopeResponse,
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
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        ConnectionMonitorEndpointFilterResponse.fromMap,
      ),
      locationDetails: pulumi.decodeOptionalObjectInput(
        map['locationDetails'],
        ConnectionMonitorEndpointLocationDetailsResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalObjectInput(
        map['scope'],
        ConnectionMonitorEndpointScopeResponse.fromMap,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
