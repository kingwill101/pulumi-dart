// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSettingHlsAkamaiSettings({
  /// Number of seconds to wait before retrying a connection to the CDN if the connection is lost.
  final pulumi.Input<int?>? connectionRetryInterval,

  /// Size, in seconds, of the file cache for streaming outputs.
  final pulumi.Input<int?>? filecacheDuration,

  /// HTTP transfer mode.
  final pulumi.Input<String?>? httpTransferMode,

  /// Number of retry attempts that are made before the channel is put into an error state.
  final pulumi.Input<int?>? numRetries,

  /// Number of seconds to wait until a restart is initiated.
  final pulumi.Input<int?>? restartDelay,

  /// Salt for authenticated Akamai.
  final pulumi.Input<String?>? salt,

  /// Token parameter for authenticated Akamai.
  final pulumi.Input<String?>? token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionRetryInterval': ?connectionRetryInterval,
      'filecacheDuration': ?filecacheDuration,
      'httpTransferMode': ?httpTransferMode,
      'numRetries': ?numRetries,
      'restartDelay': ?restartDelay,
      'salt': ?salt,
      'token': ?token,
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
      httpTransferMode: pulumi.decodeOptionalInput(
        map['httpTransferMode'],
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
      salt: pulumi.decodeOptionalInput(map['salt'], pulumi.decodeString),
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
    );
  }
}
