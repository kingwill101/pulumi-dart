// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_node_config_response.dart';
import 'google_cloud_apigee_v1_properties_response.dart';

/// Result data returned by getEnvironment.
class const GetEnvironmentResult({
  /// Optional. API Proxy type supported by the environment. The type can be set when creating the Environment and cannot be changed.
  final String? apiProxyType,

  /// Creation time of this environment as milliseconds since epoch.
  final String? createdAt,

  /// Optional. Deployment type supported by the environment. The deployment type can be set when creating the environment and cannot be changed. When you enable archive deployment, you will be **prevented from performing** a [subset of actions](/apigee/docs/api-platform/local-development/overview#prevented-actions) within the environment, including: * Managing the deployment of API proxy or shared flow revisions * Creating, updating, or deleting resource files * Creating, updating, or deleting target servers
  final String? deploymentType,

  /// Optional. Description of the environment.
  final String? description,

  /// Optional. Display name for this environment.
  final String? displayName,

  /// Optional. Url of the forward proxy to be applied to the runtime instances in this environment. Must be in the format of {scheme}://{hostname}:{port}. Note that scheme must be one of "http" or "https", and port must be supplied.
  final String? forwardProxyUri,
  final bool? hasAttachedFlowHooks,

  /// Last modification time of this environment as milliseconds since epoch.
  final String? lastModifiedAt,

  /// Name of the environment. Values must match the regular expression `^[.\\p{Alnum}-_]{1,255}$`
  final String? name,

  /// Optional. NodeConfig of the environment.
  final GoogleCloudApigeeV1NodeConfigResponse? nodeConfig,

  /// Optional. Key-value pairs that may be used for customizing the environment.
  final GoogleCloudApigeeV1PropertiesResponse? properties,

  /// State of the environment. Values other than ACTIVE means the resource is not ready to use.
  final String? state,

  /// Optional. EnvironmentType selected for the environment.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiProxyType': ?apiProxyType,
      'createdAt': ?createdAt,
      'deploymentType': ?deploymentType,
      'description': ?description,
      'displayName': ?displayName,
      'forwardProxyUri': ?forwardProxyUri,
      'hasAttachedFlowHooks': ?hasAttachedFlowHooks,
      'lastModifiedAt': ?lastModifiedAt,
      'name': ?name,
      'nodeConfig': ?nodeConfig?.toMap(),
      'properties': ?properties?.toMap(),
      'state': ?state,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiProxyType: pulumi.decodeOptional(
        map['apiProxyType'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      deploymentType: pulumi.decodeOptional(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      forwardProxyUri: pulumi.decodeOptional(
        map['forwardProxyUri'],
        pulumi.decodeString,
      ),
      hasAttachedFlowHooks: pulumi.decodeOptional(
        map['hasAttachedFlowHooks'],
        pulumi.decodeBool,
      ),
      lastModifiedAt: pulumi.decodeOptional(
        map['lastModifiedAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeConfig: pulumi.decodeNullableObject(
        map['nodeConfig'],
        GoogleCloudApigeeV1NodeConfigResponse.fromMap,
      ),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        GoogleCloudApigeeV1PropertiesResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
