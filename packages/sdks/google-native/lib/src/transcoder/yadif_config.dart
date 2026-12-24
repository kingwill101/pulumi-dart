// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Yet Another Deinterlacing Filter Configuration.
class const YadifConfig({
  /// Deinterlace all frames rather than just the frames identified as interlaced. The default is `false`.
  final pulumi.Input<bool?>? deinterlaceAllFrames,

  /// Disable spacial interlacing. The default is `false`.
  final pulumi.Input<bool?>? disableSpatialInterlacing,

  /// Specifies the deinterlacing mode to adopt. The default is `send_frame`. Supported values: - `send_frame`: Output one frame for each frame - `send_field`: Output one frame for each field
  final pulumi.Input<String?>? mode,

  /// The picture field parity assumed for the input interlaced video. The default is `auto`. Supported values: - `tff`: Assume the top field is first - `bff`: Assume the bottom field is first - `auto`: Enable automatic detection of field parity
  final pulumi.Input<String?>? parity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deinterlaceAllFrames': ?deinterlaceAllFrames,
      'disableSpatialInterlacing': ?disableSpatialInterlacing,
      'mode': ?mode,
      'parity': ?parity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deinterlaceAllFrames: pulumi.decodeOptionalInput(
        map['deinterlaceAllFrames'],
        pulumi.decodeBool,
      ),
      disableSpatialInterlacing: pulumi.decodeOptionalInput(
        map['disableSpatialInterlacing'],
        pulumi.decodeBool,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      parity: pulumi.decodeOptionalInput(map['parity'], pulumi.decodeString),
    );
  }
}
