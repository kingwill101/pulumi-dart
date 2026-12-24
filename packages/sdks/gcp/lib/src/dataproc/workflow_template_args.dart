// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_template_encryption_config.dart';
import 'workflow_template_job.dart';
import 'workflow_template_parameter.dart';
import 'workflow_template_placement.dart';

/// {@template pulumi_dataproc_workflow_template_workflow_template_args_doc}
/// The set of arguments for WorkflowTemplate.
/// {@endtemplate}
/// {@macro pulumi_dataproc_workflow_template_workflow_template_args_doc}
class const WorkflowTemplateArgs({
  /// Optional. Timeout duration for the DAG of jobs, expressed in seconds (see [JSON representation of duration](https://developers.google.com/protocol-buffers/docs/proto3#json)). The timeout duration must be from 10 minutes ("600s") to 24 hours ("86400s"). The timer begins when the first job is submitted. If the workflow is running at the end of the timeout period, any remaining jobs are cancelled, the workflow is ended, and if the workflow was running on a [managed cluster](https://www.terraform.io/dataproc/docs/concepts/workflows/using-workflows#configuring_or_selecting_a_cluster), the cluster is deleted.
  final pulumi.Input<String?>? dagTimeout,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Encryption settings for encrypting workflow template job arguments. Structure is documented below
  final pulumi.Input<WorkflowTemplateEncryptionConfig?>? encryptionConfig,

  /// (Required) The Directed Acyclic Graph of Jobs to submit. Structure is documented below
  required final pulumi.Input<List<WorkflowTemplateJob>> jobs,

  /// Optional. The labels to associate with this template. These labels will be propagated to all jobs and clusters created by the workflow instance. Label **keys** must contain 1 to 63 characters, and must conform to [RFC 1035](https://www.ietf.org/rfc/rfc1035.txt). Label **values** may be empty, but, if present, must contain 1 to 63 characters, and must conform to [RFC 1035](https://www.ietf.org/rfc/rfc1035.txt). No more than 32 labels can be associated with a template.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location for the resource
  required final pulumi.Input<String> location,

  /// (Required) The resource name of the workflow template, as described in https://docs.cloud.google.com/apis/design/resource_names. * For `projects.regions.workflowTemplates`, the resource name of the template has the following format: `projects/{project_id}/regions/{region}/workflowTemplates/{template_id}` * For `projects.locations.workflowTemplates`, the resource name of the template has the following format: `projects/{project_id}/locations/{location}/workflowTemplates/{template_id}`
  final pulumi.Input<String?>? name,

  /// Optional. Template parameters whose values are substituted into the template. Values for parameters must be provided when the template is instantiated.
  final pulumi.Input<List<WorkflowTemplateParameter>?>? parameters,

  /// WorkflowTemplate scheduling information. Structure is documented below.
  required final pulumi.Input<WorkflowTemplatePlacement> placement,

  /// The project for the resource
  final pulumi.Input<String?>? project,

  /// Output only. The current version of this workflow template.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dagTimeout': ?dagTimeout,
      'deletionPolicy': ?deletionPolicy,
      'encryptionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplateEncryptionConfig,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'jobs':
          pulumi.Input.mapInputValue<
            List<WorkflowTemplateJob>,
            List<Map<String, dynamic>>
          >(
            jobs,
            (value) =>
                pulumi.Input.encodeList<
                  WorkflowTemplateJob,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labels': ?labels,
      'location': location,
      'name': ?name,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkflowTemplateParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  WorkflowTemplateParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'placement':
          pulumi.Input.mapInputValue<
            WorkflowTemplatePlacement,
            Map<String, dynamic>
          >(placement, (value) => value.toMap()),
      'project': ?project,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dagTimeout: pulumi.decodeOptionalInput(
        map['dagTimeout'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      encryptionConfig: pulumi.decodeOptionalObjectInput(
        map['encryptionConfig'],
        WorkflowTemplateEncryptionConfig.fromMap,
      ),
      jobs: pulumi.decodeInput(
        map['jobs'],
        (value) => pulumi.decodeObjectList(value, WorkflowTemplateJob.fromMap),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectList(value, WorkflowTemplateParameter.fromMap),
      ),
      placement: pulumi.decodeObjectInput(
        map['placement'],
        WorkflowTemplatePlacement.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
