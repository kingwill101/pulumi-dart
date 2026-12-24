// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_file_response_deploymentmanager_v2.dart';
import 'import_file_response_deploymentmanager_v2.dart';

class const TargetConfigurationResponseDeploymentmanagerV2({
  /// The configuration to use for this deployment.
  required final pulumi.Input<ConfigFileResponseDeploymentmanagerV2> config,

  /// Specifies any files to import for this configuration. This can be used to import templates or other files. For example, you might import a text file in order to use the file in a template.
  required final pulumi.Input<List<ImportFileResponseDeploymentmanagerV2>>
  imports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            ConfigFileResponseDeploymentmanagerV2,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'imports':
          pulumi.Input.mapInputValue<
            List<ImportFileResponseDeploymentmanagerV2>,
            List<Map<String, dynamic>>
          >(
            imports,
            (value) =>
                pulumi.Input.encodeList<
                  ImportFileResponseDeploymentmanagerV2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        ConfigFileResponseDeploymentmanagerV2.fromMap,
      ),
      imports: pulumi.decodeInput(
        map['imports'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportFileResponseDeploymentmanagerV2.fromMap,
        ),
      ),
    );
  }
}
