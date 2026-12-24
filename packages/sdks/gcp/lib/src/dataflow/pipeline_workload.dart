// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_workload_dataflow_flex_template_request.dart';
import 'pipeline_workload_dataflow_launch_template_request.dart';

class const PipelineWorkload({
  /// Template information and additional parameters needed to launch a Dataflow job using the flex launch API.
  /// https://cloud.google.com/dataflow/docs/reference/data-pipelines/rest/v1/projects.locations.pipelines#launchflextemplaterequest
  /// Structure is documented below.
  final pulumi.Input<PipelineWorkloadDataflowFlexTemplateRequest?>?
  dataflowFlexTemplateRequest,

  /// Template information and additional parameters needed to launch a Dataflow job using the standard launch API.
  /// https://cloud.google.com/dataflow/docs/reference/data-pipelines/rest/v1/projects.locations.pipelines#launchtemplaterequest
  /// Structure is documented below.
  final pulumi.Input<PipelineWorkloadDataflowLaunchTemplateRequest?>?
  dataflowLaunchTemplateRequest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataflowFlexTemplateRequest':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineWorkloadDataflowFlexTemplateRequest,
            Map<String, dynamic>
          >(dataflowFlexTemplateRequest, (value) => value.toMap()),
      'dataflowLaunchTemplateRequest':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineWorkloadDataflowLaunchTemplateRequest,
            Map<String, dynamic>
          >(dataflowLaunchTemplateRequest, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataflowFlexTemplateRequest: pulumi.decodeOptionalObjectInput(
        map['dataflowFlexTemplateRequest'],
        PipelineWorkloadDataflowFlexTemplateRequest.fromMap,
      ),
      dataflowLaunchTemplateRequest: pulumi.decodeOptionalObjectInput(
        map['dataflowLaunchTemplateRequest'],
        PipelineWorkloadDataflowLaunchTemplateRequest.fromMap,
      ),
    );
  }
}
