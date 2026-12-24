// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_config_elementary_stream_video_stream_h264.dart';

class const JobTemplateConfigElementaryStreamVideoStream({
  /// H264 codec settings
  /// Structure is documented below.
  ///
  ///
  /// &lt;a name="nestedConfigElementaryStreamsVideoStreamH264"&gt;&lt;/a&gt;The `h264` block supports:
  final pulumi.Input<JobTemplateConfigElementaryStreamVideoStreamH264?>? h264,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'h264':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateConfigElementaryStreamVideoStreamH264,
            Map<String, dynamic>
          >(h264, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      h264: pulumi.decodeOptionalObjectInput(
        map['h264'],
        JobTemplateConfigElementaryStreamVideoStreamH264.fromMap,
      ),
    );
  }
}
