// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_config_elementary_stream_video_stream_h264.dart';

class const JobConfigElementaryStreamVideoStream({
  /// H264 codec settings
  /// Structure is documented below.
  ///
  ///
  /// &lt;a name="nestedConfigElementaryStreamsVideoStreamH264"&gt;&lt;/a&gt;The `h264` block supports:
  final pulumi.Input<JobConfigElementaryStreamVideoStreamH264?>? h264,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'h264':
          ?pulumi.Input.mapOptionalInputValue<
            JobConfigElementaryStreamVideoStreamH264,
            Map<String, dynamic>
          >(h264, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      h264: pulumi.decodeOptionalObjectInput(
        map['h264'],
        JobConfigElementaryStreamVideoStreamH264.fromMap,
      ),
    );
  }
}
