// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pages_project_deployment_configs_preview.dart';
import 'get_pages_project_deployment_configs_production.dart';

class const GetPagesProjectDeploymentConfigs({
  /// Configs for preview deploys.
  required final pulumi.Input<GetPagesProjectDeploymentConfigsPreview> preview,

  /// Configs for production deploys.
  required final pulumi.Input<GetPagesProjectDeploymentConfigsProduction>
  production,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preview':
          pulumi.Input.mapInputValue<
            GetPagesProjectDeploymentConfigsPreview,
            Map<String, dynamic>
          >(preview, (value) => value.toMap()),
      'production':
          pulumi.Input.mapInputValue<
            GetPagesProjectDeploymentConfigsProduction,
            Map<String, dynamic>
          >(production, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preview: pulumi.decodeObjectInput(
        map['preview'],
        GetPagesProjectDeploymentConfigsPreview.fromMap,
      ),
      production: pulumi.decodeObjectInput(
        map['production'],
        GetPagesProjectDeploymentConfigsProduction.fromMap,
      ),
    );
  }
}
