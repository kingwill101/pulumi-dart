// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_api_proxy_type.dart';
import 'environment_deployment_type.dart';
import 'environment_type.dart';
import 'google_cloud_apigee_v1_node_config.dart';
import 'google_cloud_apigee_v1_properties.dart';

/// {@template pulumi_apigee_v1_environment_args_doc}
/// The set of arguments for Environment.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_environment_args_doc}
class const EnvironmentArgs({
  /// Optional. API Proxy type supported by the environment. The type can be set when creating the Environment and cannot be changed.
  final pulumi.Input<EnvironmentApiProxyType?>? apiProxyType,

  /// Optional. Deployment type supported by the environment. The deployment type can be set when creating the environment and cannot be changed. When you enable archive deployment, you will be **prevented from performing** a [subset of actions](/apigee/docs/api-platform/local-development/overview#prevented-actions) within the environment, including: * Managing the deployment of API proxy or shared flow revisions * Creating, updating, or deleting resource files * Creating, updating, or deleting target servers
  final pulumi.Input<EnvironmentDeploymentType?>? deploymentType,

  /// Optional. Description of the environment.
  final pulumi.Input<String?>? description,

  /// Optional. Display name for this environment.
  final pulumi.Input<String?>? displayName,

  /// Optional. Url of the forward proxy to be applied to the runtime instances in this environment. Must be in the format of {scheme}://{hostname}:{port}. Note that scheme must be one of "http" or "https", and port must be supplied.
  final pulumi.Input<String?>? forwardProxyUri,
  final pulumi.Input<bool?>? hasAttachedFlowHooks,

  /// Name of the environment. Values must match the regular expression `^[.\\p{Alnum}-_]{1,255}$`
  final pulumi.Input<String?>? name,

  /// Optional. NodeConfig of the environment.
  final pulumi.Input<GoogleCloudApigeeV1NodeConfig?>? nodeConfig,
  required final pulumi.Input<String> organizationId,

  /// Optional. Key-value pairs that may be used for customizing the environment.
  final pulumi.Input<GoogleCloudApigeeV1Properties?>? properties,

  /// Optional. EnvironmentType selected for the environment.
  final pulumi.Input<EnvironmentType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiProxyType':
          ?pulumi.Input.mapOptionalInputValue<EnvironmentApiProxyType, String>(
            apiProxyType,
            (value) => value.wireValue,
          ),
      'deploymentType':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentDeploymentType,
            String
          >(deploymentType, (value) => value.wireValue),
      'description': ?description,
      'displayName': ?displayName,
      'forwardProxyUri': ?forwardProxyUri,
      'hasAttachedFlowHooks': ?hasAttachedFlowHooks,
      'name': ?name,
      'nodeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudApigeeV1NodeConfig,
            Map<String, dynamic>
          >(nodeConfig, (value) => value.toMap()),
      'organizationId': organizationId,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudApigeeV1Properties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'type': ?pulumi.Input.mapOptionalInputValue<EnvironmentType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiProxyType: pulumi.decodeEnumOptionalInput(
        map['apiProxyType'],
        EnvironmentApiProxyType.fromValue,
      ),
      deploymentType: pulumi.decodeEnumOptionalInput(
        map['deploymentType'],
        EnvironmentDeploymentType.fromValue,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      forwardProxyUri: pulumi.decodeOptionalInput(
        map['forwardProxyUri'],
        pulumi.decodeString,
      ),
      hasAttachedFlowHooks: pulumi.decodeOptionalInput(
        map['hasAttachedFlowHooks'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeConfig: pulumi.decodeOptionalObjectInput(
        map['nodeConfig'],
        GoogleCloudApigeeV1NodeConfig.fromMap,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        GoogleCloudApigeeV1Properties.fromMap,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        EnvironmentType.fromValue,
      ),
    );
  }
}
