// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_image_version_logging_cloudwatch.dart';

class const GetImageVersionLogging({
  /// CloudWatch Logs configuration. See `cloudwatch` below.
  required final pulumi.Input<List<GetImageVersionLoggingCloudwatch>>
  cloudwatches,

  /// Present when logging is disabled.
  required final pulumi.Input<List<Map<String, dynamic>>> disableds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatches':
          pulumi.Input.mapInputValue<
            List<GetImageVersionLoggingCloudwatch>,
            List<Map<String, dynamic>>
          >(
            cloudwatches,
            (value) =>
                pulumi.Input.encodeList<
                  GetImageVersionLoggingCloudwatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'disableds': disableds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatches: pulumi.decodeInput(
        map['cloudwatches'],
        (value) => pulumi.decodeObjectList(
          value,
          GetImageVersionLoggingCloudwatch.fromMap,
        ),
      ),
      disableds: pulumi.decodeInput(
        map['disableds'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
    );
  }
}
