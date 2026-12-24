// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_data_delivery_cloudwatch_logs.dart';
import 'project_data_delivery_s3_destination.dart';

class const ProjectDataDelivery({
  /// A block that defines the CloudWatch Log Group that stores the evaluation events. See below.
  final pulumi.Input<ProjectDataDeliveryCloudwatchLogs?>? cloudwatchLogs,

  /// A block that defines the S3 bucket and prefix that stores the evaluation events. See below.
  final pulumi.Input<ProjectDataDeliveryS3Destination?>? s3Destination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogs':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectDataDeliveryCloudwatchLogs,
            Map<String, dynamic>
          >(cloudwatchLogs, (value) => value.toMap()),
      's3Destination':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectDataDeliveryS3Destination,
            Map<String, dynamic>
          >(s3Destination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogs: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLogs'],
        ProjectDataDeliveryCloudwatchLogs.fromMap,
      ),
      s3Destination: pulumi.decodeOptionalObjectInput(
        map['s3Destination'],
        ProjectDataDeliveryS3Destination.fromMap,
      ),
    );
  }
}
