// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_image_config_code_editor_app_image_config.dart';
import 'app_image_config_jupyter_lab_image_config.dart';
import 'app_image_config_kernel_gateway_image_config.dart';

/// Input properties used for looking up and filtering AppImageConfig resources.
class const AppImageConfigState({
  /// The name of the App Image Config.
  final pulumi.Input<String?>? appImageConfigName,

  /// ARN assigned by AWS to this App Image Config.
  final pulumi.Input<String?>? arn,

  /// The CodeEditorAppImageConfig. See Code Editor App Image Config details below.
  final pulumi.Input<AppImageConfigCodeEditorAppImageConfig?>?
  codeEditorAppImageConfig,

  /// The JupyterLabAppImageConfig. See Jupyter Lab Image Config details below.
  final pulumi.Input<AppImageConfigJupyterLabImageConfig?>?
  jupyterLabImageConfig,

  /// The configuration for the file system and kernels in a SageMaker AI image running as a KernelGateway app. See Kernel Gateway Image Config details below.
  final pulumi.Input<AppImageConfigKernelGatewayImageConfig?>?
  kernelGatewayImageConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  ///
  /// &gt; **NOTE:** Exactly one of `codeEditorAppImageConfig`, `jupyterLabImageConfig`, or `kernelGatewayImageConfig` must be configured. Empty blocks (e.g., `codeEditorAppImageConfig {}`) are valid configurations.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appImageConfigName': ?appImageConfigName,
      'arn': ?arn,
      'codeEditorAppImageConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AppImageConfigCodeEditorAppImageConfig,
            Map<String, dynamic>
          >(codeEditorAppImageConfig, (value) => value.toMap()),
      'jupyterLabImageConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AppImageConfigJupyterLabImageConfig,
            Map<String, dynamic>
          >(jupyterLabImageConfig, (value) => value.toMap()),
      'kernelGatewayImageConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AppImageConfigKernelGatewayImageConfig,
            Map<String, dynamic>
          >(kernelGatewayImageConfig, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appImageConfigName: pulumi.decodeOptionalInput(
        map['appImageConfigName'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      codeEditorAppImageConfig: pulumi.decodeOptionalObjectInput(
        map['codeEditorAppImageConfig'],
        AppImageConfigCodeEditorAppImageConfig.fromMap,
      ),
      jupyterLabImageConfig: pulumi.decodeOptionalObjectInput(
        map['jupyterLabImageConfig'],
        AppImageConfigJupyterLabImageConfig.fromMap,
      ),
      kernelGatewayImageConfig: pulumi.decodeOptionalObjectInput(
        map['kernelGatewayImageConfig'],
        AppImageConfigKernelGatewayImageConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
