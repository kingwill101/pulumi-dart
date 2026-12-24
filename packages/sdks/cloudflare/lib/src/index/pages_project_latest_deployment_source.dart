// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pages_project_latest_deployment_source_config.dart';

class const PagesProjectLatestDeploymentSource({
  final pulumi.Input<PagesProjectLatestDeploymentSourceConfig?>? config,

  /// The source control management provider.
  /// Available values: "github", "gitlab".
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectLatestDeploymentSourceConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        PagesProjectLatestDeploymentSourceConfig.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
