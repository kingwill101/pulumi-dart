// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PresetVideo({
  /// The display aspect ratio of the video in the output file. Valid values are: `auto`, `1:1`, `4:3`, `3:2`, `16:9`. (Note; to better control resolution and aspect ratio of output videos, we recommend that you use the values `maxWidth`, `maxHeight`, `sizingPolicy`, `paddingPolicy`, and `displayAspectRatio` instead of `resolution` and `aspectRatio`.)
  final pulumi.Input<String?>? aspectRatio,

  /// The bit rate of the video stream in the output file, in kilobits/second. You can configure variable bit rate or constant bit rate encoding.
  final pulumi.Input<String?>? bitRate,

  /// The video codec for the output file. Valid values are `gif`, `H.264`, `mpeg2`, `vp8`, and `vp9`.
  final pulumi.Input<String?>? codec,

  /// The value that Elastic Transcoder adds to the metadata in the output file. If you set DisplayAspectRatio to auto, Elastic Transcoder chooses an aspect ratio that ensures square pixels. If you specify another option, Elastic Transcoder sets that value in the output file.
  final pulumi.Input<String?>? displayAspectRatio,

  /// Whether to use a fixed value for Video:FixedGOP. Not applicable for containers of type gif. Valid values are true and false. Also known as, Fixed Number of Frames Between Keyframes.
  final pulumi.Input<String?>? fixedGop,

  /// The frames per second for the video stream in the output file. The following values are valid: `auto`, `10`, `15`, `23.97`, `24`, `25`, `29.97`, `30`, `50`, `60`.
  final pulumi.Input<String?>? frameRate,

  /// The maximum number of frames between key frames. Not applicable for containers of type gif.
  final pulumi.Input<String?>? keyframesMaxDist,

  /// If you specify auto for FrameRate, Elastic Transcoder uses the frame rate of the input video for the frame rate of the output video, up to the maximum frame rate. If you do not specify a MaxFrameRate, Elastic Transcoder will use a default of 30.
  final pulumi.Input<String?>? maxFrameRate,

  /// The maximum height of the output video in pixels. If you specify auto, Elastic Transcoder uses 1080 (Full HD) as the default value. If you specify a numeric value, enter an even integer between 96 and 3072, inclusive.
  final pulumi.Input<String?>? maxHeight,

  /// The maximum width of the output video in pixels. If you specify auto, Elastic Transcoder uses 1920 (Full HD) as the default value. If you specify a numeric value, enter an even integer between 128 and 4096, inclusive.
  final pulumi.Input<String?>? maxWidth,

  /// When you set PaddingPolicy to Pad, Elastic Transcoder might add black bars to the top and bottom and/or left and right sides of the output video to make the total size of the output video match the values that you specified for `maxWidth` and `maxHeight`.
  final pulumi.Input<String?>? paddingPolicy,

  /// The width and height of the video in the output file, in pixels. Valid values are `auto` and `widthxheight`. (see note for `aspectRatio`)
  final pulumi.Input<String?>? resolution,

  /// A value that controls scaling of the output video. Valid values are: `Fit`, `Fill`, `Stretch`, `Keep`, `ShrinkToFit`, `ShrinkToFill`.
  final pulumi.Input<String?>? sizingPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aspectRatio': ?aspectRatio,
      'bitRate': ?bitRate,
      'codec': ?codec,
      'displayAspectRatio': ?displayAspectRatio,
      'fixedGop': ?fixedGop,
      'frameRate': ?frameRate,
      'keyframesMaxDist': ?keyframesMaxDist,
      'maxFrameRate': ?maxFrameRate,
      'maxHeight': ?maxHeight,
      'maxWidth': ?maxWidth,
      'paddingPolicy': ?paddingPolicy,
      'resolution': ?resolution,
      'sizingPolicy': ?sizingPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aspectRatio: pulumi.decodeOptionalInput(
        map['aspectRatio'],
        pulumi.decodeString,
      ),
      bitRate: pulumi.decodeOptionalInput(map['bitRate'], pulumi.decodeString),
      codec: pulumi.decodeOptionalInput(map['codec'], pulumi.decodeString),
      displayAspectRatio: pulumi.decodeOptionalInput(
        map['displayAspectRatio'],
        pulumi.decodeString,
      ),
      fixedGop: pulumi.decodeOptionalInput(
        map['fixedGop'],
        pulumi.decodeString,
      ),
      frameRate: pulumi.decodeOptionalInput(
        map['frameRate'],
        pulumi.decodeString,
      ),
      keyframesMaxDist: pulumi.decodeOptionalInput(
        map['keyframesMaxDist'],
        pulumi.decodeString,
      ),
      maxFrameRate: pulumi.decodeOptionalInput(
        map['maxFrameRate'],
        pulumi.decodeString,
      ),
      maxHeight: pulumi.decodeOptionalInput(
        map['maxHeight'],
        pulumi.decodeString,
      ),
      maxWidth: pulumi.decodeOptionalInput(
        map['maxWidth'],
        pulumi.decodeString,
      ),
      paddingPolicy: pulumi.decodeOptionalInput(
        map['paddingPolicy'],
        pulumi.decodeString,
      ),
      resolution: pulumi.decodeOptionalInput(
        map['resolution'],
        pulumi.decodeString,
      ),
      sizingPolicy: pulumi.decodeOptionalInput(
        map['sizingPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
