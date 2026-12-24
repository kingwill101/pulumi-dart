// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_network_endpoint_group_app_engine.dart';
import 'region_network_endpoint_group_cloud_function.dart';
import 'region_network_endpoint_group_cloud_run.dart';
import 'region_network_endpoint_group_psc_data.dart';
import 'region_network_endpoint_group_serverless_deployment.dart';

/// Input properties used for looking up and filtering RegionNetworkEndpointGroup resources.
class const RegionNetworkEndpointGroupState({
  /// This field is only used for SERVERLESS NEGs.
  /// Only one of cloud_run, app_engine, cloudFunction or serverlessDeployment may be set.
  /// Structure is documented below.
  final pulumi.Input<RegionNetworkEndpointGroupAppEngine?>? appEngine,

  /// This field is only used for SERVERLESS NEGs.
  /// Only one of cloud_run, app_engine, cloudFunction or serverlessDeployment may be set.
  /// Structure is documented below.
  final pulumi.Input<RegionNetworkEndpointGroupCloudFunction?>? cloudFunction,

  /// This field is only used for SERVERLESS NEGs.
  /// Only one of cloud_run, app_engine, cloudFunction or serverlessDeployment may be set.
  /// Structure is documented below.
  final pulumi.Input<RegionNetworkEndpointGroupCloudRun?>? cloudRun,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource. Provide this property when
  /// you create the resource.
  final pulumi.Input<String?>? description,

  /// Name of the resource; provided by the client when the resource is
  /// created. The name must be 1-63 characters long, and comply with
  /// RFC1035. Specifically, the name must be 1-63 characters long and match
  /// the regular expression `a-z?` which means the
  /// first character must be a lowercase letter, and all following
  /// characters must be a dash, lowercase letter, or digit, except the last
  /// character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// This field is only used for PSC and INTERNET NEGs.
  /// The URL of the network to which all network endpoints in the NEG belong. Uses
  /// "default" project network if unspecified.
  final pulumi.Input<String?>? network,

  /// Type of network endpoints in this network endpoint group. Defaults to SERVERLESS.
  /// Default value is `SERVERLESS`.
  /// Possible values are: `SERVERLESS`, `PRIVATE_SERVICE_CONNECT`, `INTERNET_IP_PORT`, `INTERNET_FQDN_PORT`, `GCE_VM_IP_PORTMAP`.
  final pulumi.Input<String?>? networkEndpointType,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// This field is only used for PSC NEGs.
  /// Structure is documented below.
  final pulumi.Input<RegionNetworkEndpointGroupPscData?>? pscData,

  /// This field is only used for PSC and INTERNET NEGs.
  /// The target service url used to set up private service connection to
  /// a Google API or a PSC Producer Service Attachment.
  final pulumi.Input<String?>? pscTargetService,

  /// A reference to the region where the regional NEGs reside.
  final pulumi.Input<String?>? region,

  /// The URI of the created resource.
  final pulumi.Input<String?>? selfLink,

  /// (Optional, Beta)
  /// This field is only used for SERVERLESS NEGs.
  /// Only one of cloudRun, appEngine, cloudFunction or serverlessDeployment may be set.
  /// Structure is documented below.
  final pulumi.Input<RegionNetworkEndpointGroupServerlessDeployment?>?
  serverlessDeployment,

  /// This field is only used for PSC NEGs.
  /// Optional URL of the subnetwork to which all network endpoints in the NEG belong.
  final pulumi.Input<String?>? subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appEngine':
          ?pulumi.Input.mapOptionalInputValue<
            RegionNetworkEndpointGroupAppEngine,
            Map<String, dynamic>
          >(appEngine, (value) => value.toMap()),
      'cloudFunction':
          ?pulumi.Input.mapOptionalInputValue<
            RegionNetworkEndpointGroupCloudFunction,
            Map<String, dynamic>
          >(cloudFunction, (value) => value.toMap()),
      'cloudRun':
          ?pulumi.Input.mapOptionalInputValue<
            RegionNetworkEndpointGroupCloudRun,
            Map<String, dynamic>
          >(cloudRun, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'name': ?name,
      'network': ?network,
      'networkEndpointType': ?networkEndpointType,
      'project': ?project,
      'pscData':
          ?pulumi.Input.mapOptionalInputValue<
            RegionNetworkEndpointGroupPscData,
            Map<String, dynamic>
          >(pscData, (value) => value.toMap()),
      'pscTargetService': ?pscTargetService,
      'region': ?region,
      'selfLink': ?selfLink,
      'serverlessDeployment':
          ?pulumi.Input.mapOptionalInputValue<
            RegionNetworkEndpointGroupServerlessDeployment,
            Map<String, dynamic>
          >(serverlessDeployment, (value) => value.toMap()),
      'subnetwork': ?subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appEngine: pulumi.decodeOptionalObjectInput(
        map['appEngine'],
        RegionNetworkEndpointGroupAppEngine.fromMap,
      ),
      cloudFunction: pulumi.decodeOptionalObjectInput(
        map['cloudFunction'],
        RegionNetworkEndpointGroupCloudFunction.fromMap,
      ),
      cloudRun: pulumi.decodeOptionalObjectInput(
        map['cloudRun'],
        RegionNetworkEndpointGroupCloudRun.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      networkEndpointType: pulumi.decodeOptionalInput(
        map['networkEndpointType'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pscData: pulumi.decodeOptionalObjectInput(
        map['pscData'],
        RegionNetworkEndpointGroupPscData.fromMap,
      ),
      pscTargetService: pulumi.decodeOptionalInput(
        map['pscTargetService'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      serverlessDeployment: pulumi.decodeOptionalObjectInput(
        map['serverlessDeployment'],
        RegionNetworkEndpointGroupServerlessDeployment.fromMap,
      ),
      subnetwork: pulumi.decodeOptionalInput(
        map['subnetwork'],
        pulumi.decodeString,
      ),
    );
  }
}
