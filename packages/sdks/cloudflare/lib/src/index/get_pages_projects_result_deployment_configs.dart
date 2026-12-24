// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pages_projects_result_deployment_configs_preview.dart';
import 'get_pages_projects_result_deployment_configs_production.dart';

class const GetPagesProjectsResultDeploymentConfigs({
  /// Configs for preview deploys.
  required final pulumi.Input<GetPagesProjectsResultDeploymentConfigsPreview>
  preview,

  /// Configs for production deploys.
  required final pulumi.Input<GetPagesProjectsResultDeploymentConfigsProduction>
  production,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preview':
          pulumi.Input.mapInputValue<
            GetPagesProjectsResultDeploymentConfigsPreview,
            Map<String, dynamic>
          >(preview, (value) => value.toMap()),
      'production':
          pulumi.Input.mapInputValue<
            GetPagesProjectsResultDeploymentConfigsProduction,
            Map<String, dynamic>
          >(production, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preview: pulumi.decodeObjectInput(
        map['preview'],
        GetPagesProjectsResultDeploymentConfigsPreview.fromMap,
      ),
      production: pulumi.decodeObjectInput(
        map['production'],
        GetPagesProjectsResultDeploymentConfigsProduction.fromMap,
      ),
    );
  }
}
