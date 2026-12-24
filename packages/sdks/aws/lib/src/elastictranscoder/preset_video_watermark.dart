// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PresetVideoWatermark({
  /// The horizontal position of the watermark unless you specify a nonzero value for `horzontalOffset`.
  final pulumi.Input<String?>? horizontalAlign,

  /// The amount by which you want the horizontal position of the watermark to be offset from the position specified by `horizontalAlign`.
  final pulumi.Input<String?>? horizontalOffset,

  /// A unique identifier for the settings for one watermark. The value of ID can be up to 40 characters long. You can specify settings for up to four watermarks.
  final pulumi.Input<String?>? id,

  /// The maximum height of the watermark.
  final pulumi.Input<String?>? maxHeight,

  /// The maximum width of the watermark.
  final pulumi.Input<String?>? maxWidth,

  /// A percentage that indicates how much you want a watermark to obscure the video in the location where it appears.
  final pulumi.Input<String?>? opacity,

  /// A value that controls scaling of the watermark. Valid values are: `Fit`, `Stretch`, `ShrinkToFit`
  final pulumi.Input<String?>? sizingPolicy,

  /// A value that determines how Elastic Transcoder interprets values that you specified for `video_watermarks.horizontal_offset`, `video_watermarks.vertical_offset`, `video_watermarks.max_width`, and `video_watermarks.max_height`. Valid values are `Content` and `Frame`.
  final pulumi.Input<String?>? target,

  /// The vertical position of the watermark unless you specify a nonzero value for `verticalAlign`. Valid values are `Top`, `Bottom`, `Center`.
  final pulumi.Input<String?>? verticalAlign,

  /// The amount by which you want the vertical position of the watermark to be offset from the position specified by `verticalAlign`
  final pulumi.Input<String?>? verticalOffset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'horizontalAlign': ?horizontalAlign,
      'horizontalOffset': ?horizontalOffset,
      'id': ?id,
      'maxHeight': ?maxHeight,
      'maxWidth': ?maxWidth,
      'opacity': ?opacity,
      'sizingPolicy': ?sizingPolicy,
      'target': ?target,
      'verticalAlign': ?verticalAlign,
      'verticalOffset': ?verticalOffset,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      horizontalAlign: pulumi.decodeOptionalInput(
        map['horizontalAlign'],
        pulumi.decodeString,
      ),
      horizontalOffset: pulumi.decodeOptionalInput(
        map['horizontalOffset'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      maxHeight: pulumi.decodeOptionalInput(
        map['maxHeight'],
        pulumi.decodeString,
      ),
      maxWidth: pulumi.decodeOptionalInput(
        map['maxWidth'],
        pulumi.decodeString,
      ),
      opacity: pulumi.decodeOptionalInput(map['opacity'], pulumi.decodeString),
      sizingPolicy: pulumi.decodeOptionalInput(
        map['sizingPolicy'],
        pulumi.decodeString,
      ),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      verticalAlign: pulumi.decodeOptionalInput(
        map['verticalAlign'],
        pulumi.decodeString,
      ),
      verticalOffset: pulumi.decodeOptionalInput(
        map['verticalOffset'],
        pulumi.decodeString,
      ),
    );
  }
}
