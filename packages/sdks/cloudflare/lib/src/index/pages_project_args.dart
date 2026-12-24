// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pages_project_build_config.dart';
import 'pages_project_deployment_configs.dart';
import 'pages_project_source.dart';

/// {@template pulumi_index_pages_project_pages_project_args_doc}
/// The set of arguments for PagesProject.
/// {@endtemplate}
/// {@macro pulumi_index_pages_project_pages_project_args_doc}
class const PagesProjectArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Configs for the project build process.
  final pulumi.Input<PagesProjectBuildConfig?>? buildConfig,

  /// Configs for deployments in a project.
  final pulumi.Input<PagesProjectDeploymentConfigs?>? deploymentConfigs,

  /// Name for the Pages project. Must begin with a lowercase letter or digit and contain only lowercase letters, digits, and hyphens.
  required final pulumi.Input<String> name,

  /// Production branch of the project. Used to identify production deployments.
  required final pulumi.Input<String> productionBranch,

  /// Configs for the project source control.
  final pulumi.Input<PagesProjectSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'buildConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectBuildConfig,
            Map<String, dynamic>
          >(buildConfig, (value) => value.toMap()),
      'deploymentConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectDeploymentConfigs,
            Map<String, dynamic>
          >(deploymentConfigs, (value) => value.toMap()),
      'name': name,
      'productionBranch': productionBranch,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      buildConfig: pulumi.decodeOptionalObjectInput(
        map['buildConfig'],
        PagesProjectBuildConfig.fromMap,
      ),
      deploymentConfigs: pulumi.decodeOptionalObjectInput(
        map['deploymentConfigs'],
        PagesProjectDeploymentConfigs.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      productionBranch: pulumi.decodeInput(
        map['productionBranch'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        PagesProjectSource.fromMap,
      ),
    );
  }
}
