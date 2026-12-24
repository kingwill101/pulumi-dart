// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_file_deploymentmanager_v2beta.dart';
import 'import_file_deploymentmanager_v2beta.dart';

class const TargetConfigurationDeploymentmanagerV2beta({
  /// The configuration to use for this deployment.
  final pulumi.Input<ConfigFileDeploymentmanagerV2beta?>? config,

  /// Specifies any files to import for this configuration. This can be used to import templates or other files. For example, you might import a text file in order to use the file in a template.
  final pulumi.Input<List<ImportFileDeploymentmanagerV2beta>?>? imports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigFileDeploymentmanagerV2beta,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'imports':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImportFileDeploymentmanagerV2beta>,
            List<Map<String, dynamic>>
          >(
            imports,
            (value) =>
                pulumi.Input.encodeList<
                  ImportFileDeploymentmanagerV2beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        ConfigFileDeploymentmanagerV2beta.fromMap,
      ),
      imports: pulumi.decodeOptionalInput(
        map['imports'],
        (value) => pulumi.decodeObjectList(
          value,
          ImportFileDeploymentmanagerV2beta.fromMap,
        ),
      ),
    );
  }
}
