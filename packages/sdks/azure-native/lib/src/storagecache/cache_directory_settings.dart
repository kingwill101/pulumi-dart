// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_active_directory_settings.dart';
import 'cache_username_download_settings.dart';

/// Cache Directory Services settings.
class const CacheDirectorySettings({
  /// Specifies settings for joining the HPC Cache to an Active Directory domain.
  final pulumi.Input<CacheActiveDirectorySettings?>? activeDirectory,

  /// Specifies settings for Extended Groups. Extended Groups allows users to be members of more than 16 groups.
  final pulumi.Input<CacheUsernameDownloadSettings?>? usernameDownload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            CacheActiveDirectorySettings,
            Map<String, dynamic>
          >(activeDirectory, (value) => value.toMap()),
      'usernameDownload':
          ?pulumi.Input.mapOptionalInputValue<
            CacheUsernameDownloadSettings,
            Map<String, dynamic>
          >(usernameDownload, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectory: pulumi.decodeOptionalObjectInput(
        map['activeDirectory'],
        CacheActiveDirectorySettings.fromMap,
      ),
      usernameDownload: pulumi.decodeOptionalObjectInput(
        map['usernameDownload'],
        CacheUsernameDownloadSettings.fromMap,
      ),
    );
  }
}
