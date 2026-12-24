// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_cluster_info_response.dart';
import 'kubernetes_role_resources_response.dart';
import 'system_data_response.dart';

/// Result data returned by getKubernetesRole.
class const GetKubernetesRoleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Host OS supported by the Kubernetes role.
  final String? hostPlatform,

  /// Platform where the runtime is hosted.
  final String? hostPlatformType,

  /// The path ID that uniquely identifies the object.
  final String? id,

  /// Role type.
  /// Expected value is 'Kubernetes'.
  final String? kind,

  /// Kubernetes cluster configuration
  final KubernetesClusterInfoResponse? kubernetesClusterInfo,

  /// Kubernetes role resources
  final KubernetesRoleResourcesResponse? kubernetesRoleResources,

  /// The object name.
  final String? name,

  /// State of Kubernetes deployment
  final String? provisioningState,

  /// Role status.
  final String? roleStatus,

  /// Metadata pertaining to creation and last modification of Role
  final SystemDataResponse? systemData,

  /// The hierarchical type of the object.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'hostPlatform': ?hostPlatform,
      'hostPlatformType': ?hostPlatformType,
      'id': ?id,
      'kind': ?kind,
      'kubernetesClusterInfo': ?kubernetesClusterInfo?.toMap(),
      'kubernetesRoleResources': ?kubernetesRoleResources?.toMap(),
      'name': ?name,
      'provisioningState': ?provisioningState,
      'roleStatus': ?roleStatus,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      hostPlatform: pulumi.decodeOptional(
        map['hostPlatform'],
        pulumi.decodeString,
      ),
      hostPlatformType: pulumi.decodeOptional(
        map['hostPlatformType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      kubernetesClusterInfo: pulumi.decodeNullableObject(
        map['kubernetesClusterInfo'],
        KubernetesClusterInfoResponse.fromMap,
      ),
      kubernetesRoleResources: pulumi.decodeNullableObject(
        map['kubernetesRoleResources'],
        KubernetesRoleResourcesResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      roleStatus: pulumi.decodeOptional(map['roleStatus'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
