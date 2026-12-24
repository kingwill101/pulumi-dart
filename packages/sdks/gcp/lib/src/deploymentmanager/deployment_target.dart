// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_target_config.dart';
import 'deployment_target_import.dart';

class const DeploymentTarget({
  /// The root configuration file to use for this deployment.
  /// Structure is documented below.
  required final pulumi.Input<DeploymentTargetConfig> config,

  /// Specifies import files for this configuration. This can be
  /// used to import templates or other files. For example, you might
  /// import a text file in order to use the file in a template.
  /// Structure is documented below.
  final pulumi.Input<List<DeploymentTargetImport>?>? imports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            DeploymentTargetConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'imports':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentTargetImport>,
            List<Map<String, dynamic>>
          >(
            imports,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentTargetImport,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        DeploymentTargetConfig.fromMap,
      ),
      imports: pulumi.decodeOptionalInput(
        map['imports'],
        (value) =>
            pulumi.decodeObjectList(value, DeploymentTargetImport.fromMap),
      ),
    );
  }
}
