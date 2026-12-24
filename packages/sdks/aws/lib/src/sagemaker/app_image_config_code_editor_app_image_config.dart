// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_image_config_code_editor_app_image_config_container_config.dart';
import 'app_image_config_code_editor_app_image_config_file_system_config.dart';

class const AppImageConfigCodeEditorAppImageConfig({
  /// The configuration used to run the application image container. See Container Config details below.
  final pulumi.Input<AppImageConfigCodeEditorAppImageConfigContainerConfig?>?
  containerConfig,

  /// The URL where the Git repository is located. See File System Config details below.
  final pulumi.Input<AppImageConfigCodeEditorAppImageConfigFileSystemConfig?>?
  fileSystemConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AppImageConfigCodeEditorAppImageConfigContainerConfig,
            Map<String, dynamic>
          >(containerConfig, (value) => value.toMap()),
      'fileSystemConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AppImageConfigCodeEditorAppImageConfigFileSystemConfig,
            Map<String, dynamic>
          >(fileSystemConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerConfig: pulumi.decodeOptionalObjectInput(
        map['containerConfig'],
        AppImageConfigCodeEditorAppImageConfigContainerConfig.fromMap,
      ),
      fileSystemConfig: pulumi.decodeOptionalObjectInput(
        map['fileSystemConfig'],
        AppImageConfigCodeEditorAppImageConfigFileSystemConfig.fromMap,
      ),
    );
  }
}
