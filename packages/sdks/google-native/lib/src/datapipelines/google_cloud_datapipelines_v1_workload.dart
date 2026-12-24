// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datapipelines_v1_launch_flex_template_request.dart';
import 'google_cloud_datapipelines_v1_launch_template_request.dart';

/// Workload details for creating the pipeline jobs.
class const GoogleCloudDatapipelinesV1Workload({
  /// Template information and additional parameters needed to launch a Dataflow job using the flex launch API.
  final pulumi.Input<GoogleCloudDatapipelinesV1LaunchFlexTemplateRequest?>?
  dataflowFlexTemplateRequest,

  /// Template information and additional parameters needed to launch a Dataflow job using the standard launch API.
  final pulumi.Input<GoogleCloudDatapipelinesV1LaunchTemplateRequest?>?
  dataflowLaunchTemplateRequest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataflowFlexTemplateRequest':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatapipelinesV1LaunchFlexTemplateRequest,
            Map<String, dynamic>
          >(dataflowFlexTemplateRequest, (value) => value.toMap()),
      'dataflowLaunchTemplateRequest':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatapipelinesV1LaunchTemplateRequest,
            Map<String, dynamic>
          >(dataflowLaunchTemplateRequest, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataflowFlexTemplateRequest: pulumi.decodeOptionalObjectInput(
        map['dataflowFlexTemplateRequest'],
        GoogleCloudDatapipelinesV1LaunchFlexTemplateRequest.fromMap,
      ),
      dataflowLaunchTemplateRequest: pulumi.decodeOptionalObjectInput(
        map['dataflowLaunchTemplateRequest'],
        GoogleCloudDatapipelinesV1LaunchTemplateRequest.fromMap,
      ),
    );
  }
}
