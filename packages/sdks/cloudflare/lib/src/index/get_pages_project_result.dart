// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pages_project_build_config.dart';
import 'get_pages_project_build_image_auto_upgrade.dart';
import 'get_pages_project_canonical_deployment.dart';
import 'get_pages_project_deployment_configs.dart';
import 'get_pages_project_latest_deployment.dart';
import 'get_pages_project_source.dart';

/// Result data returned by getPagesProject.
class const GetPagesProjectResult({
  /// Identifier.
  final String? accountId,

  /// Configs for the project build process.
  final GetPagesProjectBuildConfig? buildConfig,

  /// Present when the project is set to a retired build image major version and its builds have been moved to a newer one. `buildImageMajorVersion` in `deploymentConfigs` then reports the version the builds run on.
  final GetPagesProjectBuildImageAutoUpgrade? buildImageAutoUpgrade,

  /// Most recent production deployment of the project.
  final GetPagesProjectCanonicalDeployment? canonicalDeployment,

  /// When the project was created.
  final String? createdOn,

  /// Configs for deployments in a project.
  final GetPagesProjectDeploymentConfigs? deploymentConfigs,

  /// A list of associated custom domains for the project.
  final List<String>? domains,

  /// Framework the project is using.
  final String? framework,

  /// Version of the framework the project is using.
  final String? frameworkVersion,

  /// Name of the Pages project. Must begin with a lowercase letter or digit and contain only lowercase letters, digits, and hyphens.
  final String? id,

  /// Most recent deployment of the project.
  final GetPagesProjectLatestDeployment? latestDeployment,

  /// Name of the Pages project. Must begin with a lowercase letter or digit and contain only lowercase letters, digits, and hyphens.
  final String? name,

  /// Name of the preview script.
  final String? previewScriptName,

  /// Production branch of the project. Used to identify production deployments.
  final String? productionBranch,

  /// Name of the production script.
  final String? productionScriptName,

  /// Name of the Pages project. Must begin with a lowercase letter or digit and contain only lowercase letters, digits, and hyphens.
  final String? projectName,

  /// Configs for the project source control.
  final GetPagesProjectSource? source,

  /// The Cloudflare subdomain associated with the project.
  final String? subdomain,

  /// Whether the project uses functions.
  final bool? usesFunctions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'buildConfig': ?buildConfig?.toMap(),
      'buildImageAutoUpgrade': ?buildImageAutoUpgrade?.toMap(),
      'canonicalDeployment': ?canonicalDeployment?.toMap(),
      'createdOn': ?createdOn,
      'deploymentConfigs': ?deploymentConfigs?.toMap(),
      'domains': ?domains,
      'framework': ?framework,
      'frameworkVersion': ?frameworkVersion,
      'id': ?id,
      'latestDeployment': ?latestDeployment?.toMap(),
      'name': ?name,
      'previewScriptName': ?previewScriptName,
      'productionBranch': ?productionBranch,
      'productionScriptName': ?productionScriptName,
      'projectName': ?projectName,
      'source': ?source?.toMap(),
      'subdomain': ?subdomain,
      'usesFunctions': ?usesFunctions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      buildConfig: pulumi.decodeNullableObject(
        map['buildConfig'],
        GetPagesProjectBuildConfig.fromMap,
      ),
      buildImageAutoUpgrade: pulumi.decodeNullableObject(
        map['buildImageAutoUpgrade'],
        GetPagesProjectBuildImageAutoUpgrade.fromMap,
      ),
      canonicalDeployment: pulumi.decodeNullableObject(
        map['canonicalDeployment'],
        GetPagesProjectCanonicalDeployment.fromMap,
      ),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      deploymentConfigs: pulumi.decodeNullableObject(
        map['deploymentConfigs'],
        GetPagesProjectDeploymentConfigs.fromMap,
      ),
      domains: pulumi.decodeOptional(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      framework: pulumi.decodeOptional(map['framework'], pulumi.decodeString),
      frameworkVersion: pulumi.decodeOptional(
        map['frameworkVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      latestDeployment: pulumi.decodeNullableObject(
        map['latestDeployment'],
        GetPagesProjectLatestDeployment.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      previewScriptName: pulumi.decodeOptional(
        map['previewScriptName'],
        pulumi.decodeString,
      ),
      productionBranch: pulumi.decodeOptional(
        map['productionBranch'],
        pulumi.decodeString,
      ),
      productionScriptName: pulumi.decodeOptional(
        map['productionScriptName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeOptional(
        map['projectName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeNullableObject(
        map['source'],
        GetPagesProjectSource.fromMap,
      ),
      subdomain: pulumi.decodeOptional(map['subdomain'], pulumi.decodeString),
      usesFunctions: pulumi.decodeOptional(
        map['usesFunctions'],
        pulumi.decodeBool,
      ),
    );
  }
}
