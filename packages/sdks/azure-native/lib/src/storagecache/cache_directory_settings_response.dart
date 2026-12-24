// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_active_directory_settings_response.dart';
import 'cache_username_download_settings_response.dart';

/// Cache Directory Services settings.
class const CacheDirectorySettingsResponse({
  /// Specifies settings for joining the HPC Cache to an Active Directory domain.
  final pulumi.Input<CacheActiveDirectorySettingsResponse?>? activeDirectory,

  /// Specifies settings for Extended Groups. Extended Groups allows users to be members of more than 16 groups.
  final pulumi.Input<CacheUsernameDownloadSettingsResponse?>? usernameDownload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            CacheActiveDirectorySettingsResponse,
            Map<String, dynamic>
          >(activeDirectory, (value) => value.toMap()),
      'usernameDownload':
          ?pulumi.Input.mapOptionalInputValue<
            CacheUsernameDownloadSettingsResponse,
            Map<String, dynamic>
          >(usernameDownload, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectory: pulumi.decodeOptionalObjectInput(
        map['activeDirectory'],
        CacheActiveDirectorySettingsResponse.fromMap,
      ),
      usernameDownload: pulumi.decodeOptionalObjectInput(
        map['usernameDownload'],
        CacheUsernameDownloadSettingsResponse.fromMap,
      ),
    );
  }
}
