// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_network_endpoint_group_app_engine.dart';
import 'get_region_network_endpoint_group_cloud_function.dart';
import 'get_region_network_endpoint_group_cloud_run.dart';
import 'get_region_network_endpoint_group_psc_data.dart';
import 'get_region_network_endpoint_group_serverless_deployment.dart';

/// Result data returned by getRegionNetworkEndpointGroup.
class const GetRegionNetworkEndpointGroupResult({
  final List<GetRegionNetworkEndpointGroupAppEngine>? appEngines,
  final List<GetRegionNetworkEndpointGroupCloudFunction>? cloudFunctions,
  final List<GetRegionNetworkEndpointGroupCloudRun>? cloudRuns,
  final String? deletionPolicy,

  /// The RNEG description.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// The network to which all network endpoints in the RNEG belong.
  final String? network,

  /// Type of network endpoints in this network endpoint group.
  final String? networkEndpointType,
  final String? project,
  final List<GetRegionNetworkEndpointGroupPscData>? pscDatas,

  /// The target service url used to set up private service connection to a Google API or a PSC Producer Service Attachment.
  final String? pscTargetService,
  final String? region,
  final String? selfLink,
  final List<GetRegionNetworkEndpointGroupServerlessDeployment>?
  serverlessDeployments,

  /// subnetwork to which all network endpoints in the RNEG belong.
  final String? subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appEngines': ?switch (appEngines) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionNetworkEndpointGroupAppEngine,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'cloudFunctions': ?switch (cloudFunctions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionNetworkEndpointGroupCloudFunction,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'cloudRuns': ?switch (cloudRuns) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionNetworkEndpointGroupCloudRun,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'network': ?network,
      'networkEndpointType': ?networkEndpointType,
      'project': ?project,
      'pscDatas': ?switch (pscDatas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionNetworkEndpointGroupPscData,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'pscTargetService': ?pscTargetService,
      'region': ?region,
      'selfLink': ?selfLink,
      'serverlessDeployments': ?switch (serverlessDeployments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionNetworkEndpointGroupServerlessDeployment,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'subnetwork': ?subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appEngines: pulumi.decodeOptional(
        map['appEngines'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionNetworkEndpointGroupAppEngine.fromMap,
        ),
      ),
      cloudFunctions: pulumi.decodeOptional(
        map['cloudFunctions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionNetworkEndpointGroupCloudFunction.fromMap,
        ),
      ),
      cloudRuns: pulumi.decodeOptional(
        map['cloudRuns'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionNetworkEndpointGroupCloudRun.fromMap,
        ),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      networkEndpointType: pulumi.decodeOptional(
        map['networkEndpointType'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pscDatas: pulumi.decodeOptional(
        map['pscDatas'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionNetworkEndpointGroupPscData.fromMap,
        ),
      ),
      pscTargetService: pulumi.decodeOptional(
        map['pscTargetService'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      serverlessDeployments: pulumi.decodeOptional(
        map['serverlessDeployments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionNetworkEndpointGroupServerlessDeployment.fromMap,
        ),
      ),
      subnetwork: pulumi.decodeOptional(map['subnetwork'], pulumi.decodeString),
    );
  }
}
