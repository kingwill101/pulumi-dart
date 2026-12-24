// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_download_audio.dart';
import 'stream_download_default.dart';

/// Input properties used for looking up and filtering StreamDownload resources.
class const StreamDownloadState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// The audio-only download. Only present if this download type has been created.
  final pulumi.Input<StreamDownloadAudio?>? audio,

  /// The default video download. Only present if this download type has been created.
  final pulumi.Input<StreamDownloadDefault?>? default_,

  /// A Cloudflare-generated unique identifier for a media item.
  final pulumi.Input<String?>? identifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'audio':
          ?pulumi.Input.mapOptionalInputValue<
            StreamDownloadAudio,
            Map<String, dynamic>
          >(audio, (value) => value.toMap()),
      'default':
          ?pulumi.Input.mapOptionalInputValue<
            StreamDownloadDefault,
            Map<String, dynamic>
          >(default_, (value) => value.toMap()),
      'identifier': ?identifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      audio: pulumi.decodeOptionalObjectInput(
        map['audio'],
        StreamDownloadAudio.fromMap,
      ),
      default_: pulumi.decodeOptionalObjectInput(
        map['default'],
        StreamDownloadDefault.fromMap,
      ),
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
    );
  }
}
