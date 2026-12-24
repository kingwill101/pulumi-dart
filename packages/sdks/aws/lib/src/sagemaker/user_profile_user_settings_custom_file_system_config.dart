// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_profile_user_settings_custom_file_system_config_efs_file_system_config.dart';

class const UserProfileUserSettingsCustomFileSystemConfig({
  /// The default EBS storage settings for a private space. See EFS File System Config below.
  final pulumi.Input<
    List<UserProfileUserSettingsCustomFileSystemConfigEfsFileSystemConfig>?
  >?
  efsFileSystemConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'efsFileSystemConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              UserProfileUserSettingsCustomFileSystemConfigEfsFileSystemConfig
            >,
            List<Map<String, dynamic>>
          >(
            efsFileSystemConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  UserProfileUserSettingsCustomFileSystemConfigEfsFileSystemConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      efsFileSystemConfigs: pulumi.decodeOptionalInput(
        map['efsFileSystemConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          UserProfileUserSettingsCustomFileSystemConfigEfsFileSystemConfig
              .fromMap,
        ),
      ),
    );
  }
}
