// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datapipelines_v1_launch_flex_template_request_response.dart';
import 'google_cloud_datapipelines_v1_launch_template_request_response.dart';

/// Workload details for creating the pipeline jobs.
class const GoogleCloudDatapipelinesV1WorkloadResponse({
  /// Template information and additional parameters needed to launch a Dataflow job using the flex launch API.
  required final pulumi.Input<
    GoogleCloudDatapipelinesV1LaunchFlexTemplateRequestResponse
  >
  dataflowFlexTemplateRequest,

  /// Template information and additional parameters needed to launch a Dataflow job using the standard launch API.
  required final pulumi.Input<
    GoogleCloudDatapipelinesV1LaunchTemplateRequestResponse
  >
  dataflowLaunchTemplateRequest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataflowFlexTemplateRequest':
          pulumi.Input.mapInputValue<
            GoogleCloudDatapipelinesV1LaunchFlexTemplateRequestResponse,
            Map<String, dynamic>
          >(dataflowFlexTemplateRequest, (value) => value.toMap()),
      'dataflowLaunchTemplateRequest':
          pulumi.Input.mapInputValue<
            GoogleCloudDatapipelinesV1LaunchTemplateRequestResponse,
            Map<String, dynamic>
          >(dataflowLaunchTemplateRequest, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataflowFlexTemplateRequest: pulumi.decodeObjectInput(
        map['dataflowFlexTemplateRequest'],
        GoogleCloudDatapipelinesV1LaunchFlexTemplateRequestResponse.fromMap,
      ),
      dataflowLaunchTemplateRequest: pulumi.decodeObjectInput(
        map['dataflowLaunchTemplateRequest'],
        GoogleCloudDatapipelinesV1LaunchTemplateRequestResponse.fromMap,
      ),
    );
  }
}
