// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSettingHlsMediaStoreSettings({
  /// Number of seconds to wait before retrying a connection to the CDN if the connection is lost.
  final pulumi.Input<int?>? connectionRetryInterval,

  /// Size, in seconds, of the file cache for streaming outputs.
  final pulumi.Input<int?>? filecacheDuration,

  /// MediaStore storage class to use.
  final pulumi.Input<String?>? mediaStoreStorageClass,

  /// Number of retry attempts that are made before the channel is put into an error state.
  final pulumi.Input<int?>? numRetries,

  /// Number of seconds to wait until a restart is initiated.
  final pulumi.Input<int?>? restartDelay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionRetryInterval': ?connectionRetryInterval,
      'filecacheDuration': ?filecacheDuration,
      'mediaStoreStorageClass': ?mediaStoreStorageClass,
      'numRetries': ?numRetries,
      'restartDelay': ?restartDelay,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionRetryInterval: pulumi.decodeOptionalInput(
        map['connectionRetryInterval'],
        pulumi.decodeInt,
      ),
      filecacheDuration: pulumi.decodeOptionalInput(
        map['filecacheDuration'],
        pulumi.decodeInt,
      ),
      mediaStoreStorageClass: pulumi.decodeOptionalInput(
        map['mediaStoreStorageClass'],
        pulumi.decodeString,
      ),
      numRetries: pulumi.decodeOptionalInput(
        map['numRetries'],
        pulumi.decodeInt,
      ),
      restartDelay: pulumi.decodeOptionalInput(
        map['restartDelay'],
        pulumi.decodeInt,
      ),
    );
  }
}
