// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_hub_action_configuration_response.dart';
import 'system_data_response.dart';

/// Result data returned by getWebAppSourceControlSlot.
class const GetWebAppSourceControlSlotResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Name of branch to use for deployment.
  final String? branch,

  /// &lt;code&gt;true&lt;/code&gt; to enable deployment rollback; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final bool? deploymentRollbackEnabled,

  /// If GitHub Action is selected, than the associated configuration.
  final GitHubActionConfigurationResponse? gitHubActionConfiguration,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// &lt;code&gt;true&lt;/code&gt; if this is deployed via GitHub action.
  final bool? isGitHubAction,

  /// &lt;code&gt;true&lt;/code&gt; to limit to manual integration; &lt;code&gt;false&lt;/code&gt; to enable continuous integration (which configures webhooks into online repos like GitHub).
  final bool? isManualIntegration,

  /// &lt;code&gt;true&lt;/code&gt; for a Mercurial repository; &lt;code&gt;false&lt;/code&gt; for a Git repository.
  final bool? isMercurial,

  /// Kind of resource.
  final String? kind,

  /// The name of the resource
  final String? name,

  /// Repository or source control URL.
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
      'deploymentRollbackEnabled': ?deploymentRollbackEnabled,
      'gitHubActionConfiguration': ?gitHubActionConfiguration?.toMap(),
      'id': ?id,
      'isGitHubAction': ?isGitHubAction,
      'isManualIntegration': ?isManualIntegration,
      'isMercurial': ?isMercurial,
      'kind': ?kind,
      'name': ?name,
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
      deploymentRollbackEnabled: pulumi.decodeOptional(
        map['deploymentRollbackEnabled'],
        pulumi.decodeBool,
      ),
      gitHubActionConfiguration: pulumi.decodeNullableObject(
        map['gitHubActionConfiguration'],
        GitHubActionConfigurationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isGitHubAction: pulumi.decodeOptional(
        map['isGitHubAction'],
        pulumi.decodeBool,
      ),
      isManualIntegration: pulumi.decodeOptional(
        map['isManualIntegration'],
        pulumi.decodeBool,
      ),
      isMercurial: pulumi.decodeOptional(map['isMercurial'], pulumi.decodeBool),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      repoUrl: pulumi.decodeOptional(map['repoUrl'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
