// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pages_projects_result_build_config.dart';
import 'get_pages_projects_result_build_image_auto_upgrade.dart';
import 'get_pages_projects_result_canonical_deployment.dart';
import 'get_pages_projects_result_deployment_configs.dart';
import 'get_pages_projects_result_latest_deployment.dart';
import 'get_pages_projects_result_source.dart';

class const GetPagesProjectsResult({
  /// Configs for the project build process.
  required final pulumi.Input<GetPagesProjectsResultBuildConfig> buildConfig,

  /// Present when the project is set to a retired build image major version and its builds have been moved to a newer one. `buildImageMajorVersion` in `deploymentConfigs` then reports the version the builds run on.
  required final pulumi.Input<GetPagesProjectsResultBuildImageAutoUpgrade>
  buildImageAutoUpgrade,

  /// Most recent production deployment of the project.
  required final pulumi.Input<GetPagesProjectsResultCanonicalDeployment>
  canonicalDeployment,

  /// When the project was created.
  required final pulumi.Input<String> createdOn,

  /// Configs for deployments in a project.
  required final pulumi.Input<GetPagesProjectsResultDeploymentConfigs>
  deploymentConfigs,

  /// A list of associated custom domains for the project.
  required final pulumi.Input<List<String>> domains,

  /// Framework the project is using.
  required final pulumi.Input<String> framework,

  /// Version of the framework the project is using.
  required final pulumi.Input<String> frameworkVersion,

  /// ID of the project.
  required final pulumi.Input<String> id,

  /// Most recent deployment of the project.
  required final pulumi.Input<GetPagesProjectsResultLatestDeployment>
  latestDeployment,

  /// Name of the Pages project. Must begin with a lowercase letter or digit and contain only lowercase letters, digits, and hyphens.
  required final pulumi.Input<String> name,

  /// Name of the preview script.
  required final pulumi.Input<String> previewScriptName,

  /// Production branch of the project. Used to identify production deployments.
  required final pulumi.Input<String> productionBranch,

  /// Name of the production script.
  required final pulumi.Input<String> productionScriptName,

  /// Configs for the project source control.
  required final pulumi.Input<GetPagesProjectsResultSource> source,

  /// The Cloudflare subdomain associated with the project.
  required final pulumi.Input<String> subdomain,

  /// Whether the project uses functions.
  required final pulumi.Input<bool> usesFunctions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildConfig':
          pulumi.Input.mapInputValue<
            GetPagesProjectsResultBuildConfig,
            Map<String, dynamic>
          >(buildConfig, (value) => value.toMap()),
      'buildImageAutoUpgrade':
          pulumi.Input.mapInputValue<
            GetPagesProjectsResultBuildImageAutoUpgrade,
            Map<String, dynamic>
          >(buildImageAutoUpgrade, (value) => value.toMap()),
      'canonicalDeployment':
          pulumi.Input.mapInputValue<
            GetPagesProjectsResultCanonicalDeployment,
            Map<String, dynamic>
          >(canonicalDeployment, (value) => value.toMap()),
      'createdOn': createdOn,
      'deploymentConfigs':
          pulumi.Input.mapInputValue<
            GetPagesProjectsResultDeploymentConfigs,
            Map<String, dynamic>
          >(deploymentConfigs, (value) => value.toMap()),
      'domains': domains,
      'framework': framework,
      'frameworkVersion': frameworkVersion,
      'id': id,
      'latestDeployment':
          pulumi.Input.mapInputValue<
            GetPagesProjectsResultLatestDeployment,
            Map<String, dynamic>
          >(latestDeployment, (value) => value.toMap()),
      'name': name,
      'previewScriptName': previewScriptName,
      'productionBranch': productionBranch,
      'productionScriptName': productionScriptName,
      'source':
          pulumi.Input.mapInputValue<
            GetPagesProjectsResultSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'subdomain': subdomain,
      'usesFunctions': usesFunctions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildConfig: pulumi.decodeObjectInput(
        map['buildConfig'],
        GetPagesProjectsResultBuildConfig.fromMap,
      ),
      buildImageAutoUpgrade: pulumi.decodeObjectInput(
        map['buildImageAutoUpgrade'],
        GetPagesProjectsResultBuildImageAutoUpgrade.fromMap,
      ),
      canonicalDeployment: pulumi.decodeObjectInput(
        map['canonicalDeployment'],
        GetPagesProjectsResultCanonicalDeployment.fromMap,
      ),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      deploymentConfigs: pulumi.decodeObjectInput(
        map['deploymentConfigs'],
        GetPagesProjectsResultDeploymentConfigs.fromMap,
      ),
      domains: pulumi.decodeInput(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      framework: pulumi.decodeInput(map['framework'], pulumi.decodeString),
      frameworkVersion: pulumi.decodeInput(
        map['frameworkVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      latestDeployment: pulumi.decodeObjectInput(
        map['latestDeployment'],
        GetPagesProjectsResultLatestDeployment.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      previewScriptName: pulumi.decodeInput(
        map['previewScriptName'],
        pulumi.decodeString,
      ),
      productionBranch: pulumi.decodeInput(
        map['productionBranch'],
        pulumi.decodeString,
      ),
      productionScriptName: pulumi.decodeInput(
        map['productionScriptName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeObjectInput(
        map['source'],
        GetPagesProjectsResultSource.fromMap,
      ),
      subdomain: pulumi.decodeInput(map['subdomain'], pulumi.decodeString),
      usesFunctions: pulumi.decodeInput(
        map['usesFunctions'],
        pulumi.decodeBool,
      ),
    );
  }
}
