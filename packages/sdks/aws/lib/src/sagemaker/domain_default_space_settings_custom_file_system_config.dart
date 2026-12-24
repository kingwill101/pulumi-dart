// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_default_space_settings_custom_file_system_config_efs_file_system_config.dart';

class const DomainDefaultSpaceSettingsCustomFileSystemConfig({
  /// The default EBS storage settings for a private space. See `efsFileSystemConfig` Block below.
  final pulumi.Input<
    DomainDefaultSpaceSettingsCustomFileSystemConfigEfsFileSystemConfig?
  >?
  efsFileSystemConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'efsFileSystemConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultSpaceSettingsCustomFileSystemConfigEfsFileSystemConfig,
            Map<String, dynamic>
          >(efsFileSystemConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      efsFileSystemConfig: pulumi.decodeOptionalObjectInput(
        map['efsFileSystemConfig'],
        DomainDefaultSpaceSettingsCustomFileSystemConfigEfsFileSystemConfig
            .fromMap,
      ),
    );
  }
}
