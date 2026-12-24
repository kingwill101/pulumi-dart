// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_connection_routing_mode.dart';
import 'private_connection_type.dart';

/// {@template pulumi_vmwareengine_v1_private_connection_args_doc}
/// The set of arguments for PrivateConnection.
/// {@endtemplate}
/// {@macro pulumi_vmwareengine_v1_private_connection_args_doc}
class const PrivateConnectionArgs({
  /// Optional. User-provided description for this private connection.
  final pulumi.Input<String?>? description,
  final pulumi.Input<String?>? location,

  /// Required. The user-provided identifier of the new private connection. This identifier must be unique among private connection resources within the parent and becomes the final token in the name URI. The identifier must meet the following requirements: * Only contains 1-63 alphanumeric characters and hyphens * Begins with an alphabetical character * Ends with a non-hyphen character * Not formatted as a UUID * Complies with [RFC 1034](https://datatracker.ietf.org/doc/html/rfc1034) (section 3.5)
  required final pulumi.Input<String> privateConnectionId,
  final pulumi.Input<String?>? project,

  /// Optional. A request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server guarantees that a request doesn't result in creation of duplicate commitments for at least 60 minutes. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Optional. Routing Mode. Default value is set to GLOBAL. For type = PRIVATE_SERVICE_ACCESS, this field can be set to GLOBAL or REGIONAL, for other types only GLOBAL is supported.
  final pulumi.Input<PrivateConnectionRoutingMode?>? routingMode,

  /// Service network to create private connection. Specify the name in the following form: `projects/{project}/global/networks/{network_id}` For type = PRIVATE_SERVICE_ACCESS, this field represents servicenetworking VPC, e.g. projects/project-tp/global/networks/servicenetworking. For type = NETAPP_CLOUD_VOLUME, this field represents NetApp service VPC, e.g. projects/project-tp/global/networks/netapp-tenant-vpc. For type = DELL_POWERSCALE, this field represent Dell service VPC, e.g. projects/project-tp/global/networks/dell-tenant-vpc. For type= THIRD_PARTY_SERVICE, this field could represent a consumer VPC or any other producer VPC to which the VMware Engine Network needs to be connected, e.g. projects/project/global/networks/vpc.
  required final pulumi.Input<String> serviceNetwork,

  /// Private connection type.
  required final pulumi.Input<PrivateConnectionType> type,

  /// The relative resource name of Legacy VMware Engine network. Specify the name in the following form: `projects/{project}/locations/{location}/vmwareEngineNetworks/{vmware_engine_network_id}` where `{project}`, `{location}` will be same as specified in private connection resource name and `{vmware_engine_network_id}` will be in the form of `{location}`-default e.g. projects/project/locations/us-central1/vmwareEngineNetworks/us-central1-default.
  required final pulumi.Input<String> vmwareEngineNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'location': ?location,
      'privateConnectionId': privateConnectionId,
      'project': ?project,
      'requestId': ?requestId,
      'routingMode':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateConnectionRoutingMode,
            String
          >(routingMode, (value) => value.wireValue),
      'serviceNetwork': serviceNetwork,
      'type': pulumi.Input.mapInputValue<PrivateConnectionType, String>(
        type,
        (value) => value.wireValue,
      ),
      'vmwareEngineNetwork': vmwareEngineNetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      privateConnectionId: pulumi.decodeInput(
        map['privateConnectionId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      routingMode: pulumi.decodeEnumOptionalInput(
        map['routingMode'],
        PrivateConnectionRoutingMode.fromValue,
      ),
      serviceNetwork: pulumi.decodeInput(
        map['serviceNetwork'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeEnumInput(
        map['type'],
        PrivateConnectionType.fromValue,
      ),
      vmwareEngineNetwork: pulumi.decodeInput(
        map['vmwareEngineNetwork'],
        pulumi.decodeString,
      ),
    );
  }
}
