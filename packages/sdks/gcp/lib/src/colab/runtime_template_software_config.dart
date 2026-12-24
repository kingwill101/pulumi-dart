// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'runtime_template_software_config_colab_image.dart';
import 'runtime_template_software_config_env.dart';
import 'runtime_template_software_config_post_startup_script_config.dart';

class const RuntimeTemplateSoftwareConfig({
  /// Colab Image Configuration.
  /// Structure is documented below.
  final pulumi.Input<RuntimeTemplateSoftwareConfigColabImage?>? colabImage,

  /// Environment variables to be passed to the container.
  /// Structure is documented below.
  final pulumi.Input<List<RuntimeTemplateSoftwareConfigEnv>?>? envs,

  /// Post startup script config.
  /// Structure is documented below.
  final pulumi.Input<RuntimeTemplateSoftwareConfigPostStartupScriptConfig?>?
  postStartupScriptConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'colabImage':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeTemplateSoftwareConfigColabImage,
            Map<String, dynamic>
          >(colabImage, (value) => value.toMap()),
      'envs':
          ?pulumi.Input.mapOptionalInputValue<
            List<RuntimeTemplateSoftwareConfigEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  RuntimeTemplateSoftwareConfigEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'postStartupScriptConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeTemplateSoftwareConfigPostStartupScriptConfig,
            Map<String, dynamic>
          >(postStartupScriptConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      colabImage: pulumi.decodeOptionalObjectInput(
        map['colabImage'],
        RuntimeTemplateSoftwareConfigColabImage.fromMap,
      ),
      envs: pulumi.decodeOptionalInput(
        map['envs'],
        (value) => pulumi.decodeObjectList(
          value,
          RuntimeTemplateSoftwareConfigEnv.fromMap,
        ),
      ),
      postStartupScriptConfig: pulumi.decodeOptionalObjectInput(
        map['postStartupScriptConfig'],
        RuntimeTemplateSoftwareConfigPostStartupScriptConfig.fromMap,
      ),
    );
  }
}
