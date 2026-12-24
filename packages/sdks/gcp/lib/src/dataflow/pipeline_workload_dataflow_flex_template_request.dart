// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_workload_dataflow_flex_template_request_launch_parameter.dart';

class const PipelineWorkloadDataflowFlexTemplateRequest({
  /// Parameter to launch a job from a Flex Template.
  /// https://cloud.google.com/dataflow/docs/reference/data-pipelines/rest/v1/projects.locations.pipelines#launchflextemplateparameter
  /// Structure is documented below.
  required final pulumi.Input<
    PipelineWorkloadDataflowFlexTemplateRequestLaunchParameter
  >
  launchParameter,

  /// The regional endpoint to which to direct the request. For example, us-central1, us-west1.
  required final pulumi.Input<String> location,

  /// The ID of the Cloud Platform project that the job belongs to.
  required final pulumi.Input<String> projectId,

  /// If true, the request is validated but not actually executed. Defaults to false.
  final pulumi.Input<bool?>? validateOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'launchParameter':
          pulumi.Input.mapInputValue<
            PipelineWorkloadDataflowFlexTemplateRequestLaunchParameter,
            Map<String, dynamic>
          >(launchParameter, (value) => value.toMap()),
      'location': location,
      'projectId': projectId,
      'validateOnly': ?validateOnly,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      launchParameter: pulumi.decodeObjectInput(
        map['launchParameter'],
        PipelineWorkloadDataflowFlexTemplateRequestLaunchParameter.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      validateOnly: pulumi.decodeOptionalInput(
        map['validateOnly'],
        pulumi.decodeBool,
      ),
    );
  }
}
