// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_endpoint_group_app_engine_response.dart';
import 'network_endpoint_group_cloud_function_response.dart';
import 'network_endpoint_group_cloud_run_response.dart';
import 'network_endpoint_group_lb_network_endpoint_group_response.dart';
import 'network_endpoint_group_psc_data_response.dart';
import 'network_endpoint_group_serverless_deployment_response.dart';

/// Result data returned by getRegionNetworkEndpointGroup.
class const GetRegionNetworkEndpointGroupResult({
  /// Metadata defined as annotations on the network endpoint group.
  final Map<String, String>? annotations,

  /// Only valid when networkEndpointType is "SERVERLESS". Only one of cloudRun, appEngine or cloudFunction may be set.
  final NetworkEndpointGroupAppEngineResponse? appEngine,

  /// Only valid when networkEndpointType is "GCE_VM_IP_PORT" and the NEG is regional.
  final String? clientPortMappingMode,

  /// Only valid when networkEndpointType is "SERVERLESS". Only one of cloudRun, appEngine or cloudFunction may be set.
  final NetworkEndpointGroupCloudFunctionResponse? cloudFunction,

  /// Only valid when networkEndpointType is "SERVERLESS". Only one of cloudRun, appEngine or cloudFunction may be set.
  final NetworkEndpointGroupCloudRunResponse? cloudRun,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// The default port used if the port number is not specified in the network endpoint.
  final int? defaultPort,

  /// An optional description of this resource. Provide this property when you create the resource.
  final String? description,

  /// Type of the resource. Always compute#networkEndpointGroup for network endpoint group.
  final String? kind,

  /// This field is only valid when the network endpoint group is used for load balancing. [Deprecated] This field is deprecated.
  final NetworkEndpointGroupLbNetworkEndpointGroupResponse? loadBalancer,

  /// Name of the resource; provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final String? name,

  /// The URL of the network to which all network endpoints in the NEG belong. Uses "default" project network if unspecified.
  final String? network,

  /// Type of network endpoints in this network endpoint group. Can be one of GCE_VM_IP, GCE_VM_IP_PORT, NON_GCP_PRIVATE_IP_PORT, INTERNET_FQDN_PORT, INTERNET_IP_PORT, SERVERLESS, PRIVATE_SERVICE_CONNECT.
  final String? networkEndpointType,
  final NetworkEndpointGroupPscDataResponse? pscData,

  /// The target service url used to set up private service connection to a Google API or a PSC Producer Service Attachment. An example value is: "asia-northeast3-cloudkms.googleapis.com"
  final String? pscTargetService,

  /// The URL of the region where the network endpoint group is located.
  final String? region,

  /// Server-defined URL for the resource.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,

  /// Only valid when networkEndpointType is "SERVERLESS". Only one of cloudRun, appEngine, cloudFunction or serverlessDeployment may be set.
  final NetworkEndpointGroupServerlessDeploymentResponse? serverlessDeployment,

  /// [Output only] Number of network endpoints in the network endpoint group.
  final int? size,

  /// Optional URL of the subnetwork to which all network endpoints in the NEG belong.
  final String? subnetwork,

  /// Specify the type of this network endpoint group. Only LOAD_BALANCING is valid for now.
  final String? type,

  /// The URL of the zone where the network endpoint group is located.
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'appEngine': ?appEngine?.toMap(),
      'clientPortMappingMode': ?clientPortMappingMode,
      'cloudFunction': ?cloudFunction?.toMap(),
      'cloudRun': ?cloudRun?.toMap(),
      'creationTimestamp': ?creationTimestamp,
      'defaultPort': ?defaultPort,
      'description': ?description,
      'kind': ?kind,
      'loadBalancer': ?loadBalancer?.toMap(),
      'name': ?name,
      'network': ?network,
      'networkEndpointType': ?networkEndpointType,
      'pscData': ?pscData?.toMap(),
      'pscTargetService': ?pscTargetService,
      'region': ?region,
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'serverlessDeployment': ?serverlessDeployment?.toMap(),
      'size': ?size,
      'subnetwork': ?subnetwork,
      'type': ?type,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      appEngine: pulumi.decodeNullableObject(
        map['appEngine'],
        NetworkEndpointGroupAppEngineResponse.fromMap,
      ),
      clientPortMappingMode: pulumi.decodeOptional(
        map['clientPortMappingMode'],
        pulumi.decodeString,
      ),
      cloudFunction: pulumi.decodeNullableObject(
        map['cloudFunction'],
        NetworkEndpointGroupCloudFunctionResponse.fromMap,
      ),
      cloudRun: pulumi.decodeNullableObject(
        map['cloudRun'],
        NetworkEndpointGroupCloudRunResponse.fromMap,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      defaultPort: pulumi.decodeOptional(map['defaultPort'], pulumi.decodeInt),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      loadBalancer: pulumi.decodeNullableObject(
        map['loadBalancer'],
        NetworkEndpointGroupLbNetworkEndpointGroupResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      networkEndpointType: pulumi.decodeOptional(
        map['networkEndpointType'],
        pulumi.decodeString,
      ),
      pscData: pulumi.decodeNullableObject(
        map['pscData'],
        NetworkEndpointGroupPscDataResponse.fromMap,
      ),
      pscTargetService: pulumi.decodeOptional(
        map['pscTargetService'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      serverlessDeployment: pulumi.decodeNullableObject(
        map['serverlessDeployment'],
        NetworkEndpointGroupServerlessDeploymentResponse.fromMap,
      ),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeInt),
      subnetwork: pulumi.decodeOptional(map['subnetwork'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
