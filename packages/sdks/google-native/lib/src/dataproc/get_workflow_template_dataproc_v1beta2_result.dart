// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ordered_job_response_dataproc_v1beta2.dart';
import 'template_parameter_response_dataproc_v1beta2.dart';
import 'workflow_template_placement_response_dataproc_v1beta2.dart';

/// Result data returned by getWorkflowTemplate.
class const GetWorkflowTemplateDataprocV1beta2Result({
  /// The time template was created.
  final String? createTime,

  /// Optional. Timeout duration for the DAG of jobs, expressed in seconds (see JSON representation of duration (https://developers.google.com/protocol-buffers/docs/proto3#json)). The timeout duration must be from 10 minutes ("600s") to 24 hours ("86400s"). The timer begins when the first job is submitted. If the workflow is running at the end of the timeout period, any remaining jobs are cancelled, the workflow is ended, and if the workflow was running on a managed cluster, the cluster is deleted.
  final String? dagTimeout,

  /// The Directed Acyclic Graph of Jobs to submit.
  final List<OrderedJobResponseDataprocV1beta2>? jobs,

  /// Optional. The labels to associate with this template. These labels will be propagated to all jobs and clusters created by the workflow instance.Label keys must contain 1 to 63 characters, and must conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt).Label values may be empty, but, if present, must contain 1 to 63 characters, and must conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt).No more than 32 labels can be associated with a template.
  final Map<String, String>? labels,

  /// The resource name of the workflow template, as described in https://cloud.google.com/apis/design/resource_names. For projects.regions.workflowTemplates, the resource name of the template has the following format: projects/{project_id}/regions/{region}/workflowTemplates/{template_id} For projects.locations.workflowTemplates, the resource name of the template has the following format: projects/{project_id}/locations/{location}/workflowTemplates/{template_id}
  final String? name,

  /// Optional. Template parameters whose values are substituted into the template. Values for parameters must be provided when the template is instantiated.
  final List<TemplateParameterResponseDataprocV1beta2>? parameters,

  /// WorkflowTemplate scheduling information.
  final WorkflowTemplatePlacementResponseDataprocV1beta2? placement,

  /// The time template was last updated.
  final String? updateTime,

  /// Optional. Used to perform a consistent read-modify-write.This field should be left blank for a CreateWorkflowTemplate request. It is required for an UpdateWorkflowTemplate request, and must match the current server version. A typical update template flow would fetch the current template with a GetWorkflowTemplate request, which will return the current template with the version field filled in with the current server version. The user updates other fields in the template, then returns it as part of the UpdateWorkflowTemplate request.
  final int? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'dagTimeout': ?dagTimeout,
      'jobs': ?switch (jobs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            OrderedJobResponseDataprocV1beta2,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'labels': ?labels,
      'name': ?name,
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            TemplateParameterResponseDataprocV1beta2,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'placement': ?placement?.toMap(),
      'updateTime': ?updateTime,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dagTimeout: pulumi.decodeOptional(map['dagTimeout'], pulumi.decodeString),
      jobs: pulumi.decodeOptional(
        map['jobs'],
        (value) => pulumi.decodeObjectList(
          value,
          OrderedJobResponseDataprocV1beta2.fromMap,
        ),
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          TemplateParameterResponseDataprocV1beta2.fromMap,
        ),
      ),
      placement: pulumi.decodeNullableObject(
        map['placement'],
        WorkflowTemplatePlacementResponseDataprocV1beta2.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeInt),
    );
  }
}
