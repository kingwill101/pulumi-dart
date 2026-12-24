// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'github_action_configuration_response.dart';
import 'system_data_response.dart';

/// Result data returned by getContainerAppsSourceControl.
class const GetContainerAppsSourceControlResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The branch which will trigger the auto deployment
  final String? branch,

  /// Container App Revision Template with all possible settings and the
  /// defaults if user did not provide them. The defaults are populated
  /// as they were at the creation time
  final GithubActionConfigurationResponse? githubActionConfiguration,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Current provisioning State of the operation
  final String? operationState,

  /// The repo url which will be integrated to ContainerApp.
  final String? repoUrl,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'branch': ?branch,
      'githubActionConfiguration': ?githubActionConfiguration?.toMap(),
      'id': ?id,
      'name': ?name,
      'operationState': ?operationState,
      'repoUrl': ?repoUrl,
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
      branch: pulumi.decodeOptional(map['branch'], pulumi.decodeString),
      githubActionConfiguration: pulumi.decodeNullableObject(
        map['githubActionConfiguration'],
        GithubActionConfigurationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      operationState: pulumi.decodeOptional(
        map['operationState'],
        pulumi.decodeString,
      ),
      repoUrl: pulumi.decodeOptional(map['repoUrl'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
