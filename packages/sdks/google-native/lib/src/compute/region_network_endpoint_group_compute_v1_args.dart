// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_endpoint_group_app_engine_compute_v1.dart';
import 'network_endpoint_group_cloud_function_compute_v1.dart';
import 'network_endpoint_group_cloud_run_compute_v1.dart';
import 'region_network_endpoint_group_network_endpoint_type_compute_v1.dart';

/// {@template pulumi_compute_v1_region_network_endpoint_group_compute_v1_args_doc}
/// The set of arguments for RegionNetworkEndpointGroup.
/// {@endtemplate}
/// {@macro pulumi_compute_v1_region_network_endpoint_group_compute_v1_args_doc}
class const RegionNetworkEndpointGroupComputeV1Args({
  /// Metadata defined as annotations on the network endpoint group.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Only valid when networkEndpointType is "SERVERLESS". Only one of cloudRun, appEngine or cloudFunction may be set.
  final pulumi.Input<NetworkEndpointGroupAppEngineComputeV1?>? appEngine,

  /// Only valid when networkEndpointType is "SERVERLESS". Only one of cloudRun, appEngine or cloudFunction may be set.
  final pulumi.Input<NetworkEndpointGroupCloudFunctionComputeV1?>?
  cloudFunction,

  /// Only valid when networkEndpointType is "SERVERLESS". Only one of cloudRun, appEngine or cloudFunction may be set.
  final pulumi.Input<NetworkEndpointGroupCloudRunComputeV1?>? cloudRun,

  /// The default port used if the port number is not specified in the network endpoint.
  final pulumi.Input<int?>? defaultPort,

  /// An optional description of this resource. Provide this property when you create the resource.
  final pulumi.Input<String?>? description,

  /// Name of the resource; provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// The URL of the network to which all network endpoints in the NEG belong. Uses "default" project network if unspecified.
  final pulumi.Input<String?>? network,

  /// Type of network endpoints in this network endpoint group. Can be one of GCE_VM_IP, GCE_VM_IP_PORT, NON_GCP_PRIVATE_IP_PORT, INTERNET_FQDN_PORT, INTERNET_IP_PORT, SERVERLESS, PRIVATE_SERVICE_CONNECT.
  final pulumi.Input<RegionNetworkEndpointGroupNetworkEndpointTypeComputeV1?>?
  networkEndpointType,
  final pulumi.Input<String?>? project,
  final pulumi.Input<Map<String, dynamic>?>? pscData,

  /// The target service url used to set up private service connection to a Google API or a PSC Producer Service Attachment. An example value is: "asia-northeast3-cloudkms.googleapis.com"
  final pulumi.Input<String?>? pscTargetService,
  required final pulumi.Input<String> region,

  /// An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported ( 00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Optional URL of the subnetwork to which all network endpoints in the NEG belong.
  final pulumi.Input<String?>? subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'appEngine':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkEndpointGroupAppEngineComputeV1,
            Map<String, dynamic>
          >(appEngine, (value) => value.toMap()),
      'cloudFunction':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkEndpointGroupCloudFunctionComputeV1,
            Map<String, dynamic>
          >(cloudFunction, (value) => value.toMap()),
      'cloudRun':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkEndpointGroupCloudRunComputeV1,
            Map<String, dynamic>
          >(cloudRun, (value) => value.toMap()),
      'defaultPort': ?defaultPort,
      'description': ?description,
      'name': ?name,
      'network': ?network,
      'networkEndpointType':
          ?pulumi.Input.mapOptionalInputValue<
            RegionNetworkEndpointGroupNetworkEndpointTypeComputeV1,
            String
          >(networkEndpointType, (value) => value.wireValue),
      'project': ?project,
      'pscData': ?pscData,
      'pscTargetService': ?pscTargetService,
      'region': region,
      'requestId': ?requestId,
      'subnetwork': ?subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      appEngine: pulumi.decodeOptionalObjectInput(
        map['appEngine'],
        NetworkEndpointGroupAppEngineComputeV1.fromMap,
      ),
      cloudFunction: pulumi.decodeOptionalObjectInput(
        map['cloudFunction'],
        NetworkEndpointGroupCloudFunctionComputeV1.fromMap,
      ),
      cloudRun: pulumi.decodeOptionalObjectInput(
        map['cloudRun'],
        NetworkEndpointGroupCloudRunComputeV1.fromMap,
      ),
      defaultPort: pulumi.decodeOptionalInput(
        map['defaultPort'],
        pulumi.decodeInt,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      networkEndpointType: pulumi.decodeEnumOptionalInput(
        map['networkEndpointType'],
        RegionNetworkEndpointGroupNetworkEndpointTypeComputeV1.fromValue,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pscData: pulumi.decodeOptionalInput(
        map['pscData'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      pscTargetService: pulumi.decodeOptionalInput(
        map['pscTargetService'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      subnetwork: pulumi.decodeOptionalInput(
        map['subnetwork'],
        pulumi.decodeString,
      ),
    );
  }
}
