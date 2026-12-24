// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pages_project_canonical_deployment_source_config.dart';

class const GetPagesProjectCanonicalDeploymentSource({
  required final pulumi.Input<GetPagesProjectCanonicalDeploymentSourceConfig>
  config,

  /// The source control management provider.
  /// Available values: "github", "gitlab".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            GetPagesProjectCanonicalDeploymentSourceConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        GetPagesProjectCanonicalDeploymentSourceConfig.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
