// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pages_project_deployment_configs_preview.dart';
import 'pages_project_deployment_configs_production.dart';

class const PagesProjectDeploymentConfigs({
  /// Configs for preview deploys.
  final pulumi.Input<PagesProjectDeploymentConfigsPreview?>? preview,

  /// Configs for production deploys.
  final pulumi.Input<PagesProjectDeploymentConfigsProduction?>? production,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preview':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectDeploymentConfigsPreview,
            Map<String, dynamic>
          >(preview, (value) => value.toMap()),
      'production':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectDeploymentConfigsProduction,
            Map<String, dynamic>
          >(production, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preview: pulumi.decodeOptionalObjectInput(
        map['preview'],
        PagesProjectDeploymentConfigsPreview.fromMap,
      ),
      production: pulumi.decodeOptionalObjectInput(
        map['production'],
        PagesProjectDeploymentConfigsProduction.fromMap,
      ),
    );
  }
}
