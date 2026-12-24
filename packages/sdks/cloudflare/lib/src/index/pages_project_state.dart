// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pages_project_build_config.dart';
import 'pages_project_build_image_auto_upgrade.dart';
import 'pages_project_canonical_deployment.dart';
import 'pages_project_deployment_configs.dart';
import 'pages_project_latest_deployment.dart';
import 'pages_project_source.dart';

/// Input properties used for looking up and filtering PagesProject resources.
class const PagesProjectState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Configs for the project build process.
  final pulumi.Input<PagesProjectBuildConfig?>? buildConfig,

  /// Present when the project is set to a retired build image major version and its builds have been moved to a newer one. `buildImageMajorVersion` in `deploymentConfigs` then reports the version the builds run on.
  final pulumi.Input<PagesProjectBuildImageAutoUpgrade?>? buildImageAutoUpgrade,

  /// Most recent production deployment of the project.
  final pulumi.Input<PagesProjectCanonicalDeployment?>? canonicalDeployment,

  /// When the project was created.
  final pulumi.Input<String?>? createdOn,

  /// Configs for deployments in a project.
  final pulumi.Input<PagesProjectDeploymentConfigs?>? deploymentConfigs,

  /// A list of associated custom domains for the project.
  final pulumi.Input<List<String>?>? domains,

  /// Framework the project is using.
  final pulumi.Input<String?>? framework,

  /// Version of the framework the project is using.
  final pulumi.Input<String?>? frameworkVersion,

  /// Most recent deployment of the project.
  final pulumi.Input<PagesProjectLatestDeployment?>? latestDeployment,

  /// Name for the Pages project. Must begin with a lowercase letter or digit and contain only lowercase letters, digits, and hyphens.
  final pulumi.Input<String?>? name,

  /// Name of the preview script.
  final pulumi.Input<String?>? previewScriptName,

  /// Production branch of the project. Used to identify production deployments.
  final pulumi.Input<String?>? productionBranch,

  /// Name of the production script.
  final pulumi.Input<String?>? productionScriptName,

  /// Configs for the project source control.
  final pulumi.Input<PagesProjectSource?>? source,

  /// The Cloudflare subdomain associated with the project.
  final pulumi.Input<String?>? subdomain,

  /// Whether the project uses functions.
  final pulumi.Input<bool?>? usesFunctions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'buildConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectBuildConfig,
            Map<String, dynamic>
          >(buildConfig, (value) => value.toMap()),
      'buildImageAutoUpgrade':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectBuildImageAutoUpgrade,
            Map<String, dynamic>
          >(buildImageAutoUpgrade, (value) => value.toMap()),
      'canonicalDeployment':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectCanonicalDeployment,
            Map<String, dynamic>
          >(canonicalDeployment, (value) => value.toMap()),
      'createdOn': ?createdOn,
      'deploymentConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectDeploymentConfigs,
            Map<String, dynamic>
          >(deploymentConfigs, (value) => value.toMap()),
      'domains': ?domains,
      'framework': ?framework,
      'frameworkVersion': ?frameworkVersion,
      'latestDeployment':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectLatestDeployment,
            Map<String, dynamic>
          >(latestDeployment, (value) => value.toMap()),
      'name': ?name,
      'previewScriptName': ?previewScriptName,
      'productionBranch': ?productionBranch,
      'productionScriptName': ?productionScriptName,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'subdomain': ?subdomain,
      'usesFunctions': ?usesFunctions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      buildConfig: pulumi.decodeOptionalObjectInput(
        map['buildConfig'],
        PagesProjectBuildConfig.fromMap,
      ),
      buildImageAutoUpgrade: pulumi.decodeOptionalObjectInput(
        map['buildImageAutoUpgrade'],
        PagesProjectBuildImageAutoUpgrade.fromMap,
      ),
      canonicalDeployment: pulumi.decodeOptionalObjectInput(
        map['canonicalDeployment'],
        PagesProjectCanonicalDeployment.fromMap,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      deploymentConfigs: pulumi.decodeOptionalObjectInput(
        map['deploymentConfigs'],
        PagesProjectDeploymentConfigs.fromMap,
      ),
      domains: pulumi.decodeOptionalInput(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      framework: pulumi.decodeOptionalInput(
        map['framework'],
        pulumi.decodeString,
      ),
      frameworkVersion: pulumi.decodeOptionalInput(
        map['frameworkVersion'],
        pulumi.decodeString,
      ),
      latestDeployment: pulumi.decodeOptionalObjectInput(
        map['latestDeployment'],
        PagesProjectLatestDeployment.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      previewScriptName: pulumi.decodeOptionalInput(
        map['previewScriptName'],
        pulumi.decodeString,
      ),
      productionBranch: pulumi.decodeOptionalInput(
        map['productionBranch'],
        pulumi.decodeString,
      ),
      productionScriptName: pulumi.decodeOptionalInput(
        map['productionScriptName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        PagesProjectSource.fromMap,
      ),
      subdomain: pulumi.decodeOptionalInput(
        map['subdomain'],
        pulumi.decodeString,
      ),
      usesFunctions: pulumi.decodeOptionalInput(
        map['usesFunctions'],
        pulumi.decodeBool,
      ),
    );
  }
}
