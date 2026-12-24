// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_encryption_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_pipeline_job_detail_response.dart';
import 'google_cloud_aiplatform_v1beta1_pipeline_job_runtime_config_response.dart';
import 'google_cloud_aiplatform_v1beta1_pipeline_template_metadata_response.dart';
import 'google_rpc_status_response_aiplatform_v1beta1.dart';

/// An instance of a machine learning PipelineJob.
class const GoogleCloudAiplatformV1beta1PipelineJobResponse({
  /// Pipeline creation time.
  required final pulumi.Input<String> createTime,

  /// The display name of the Pipeline. The name can be up to 128 characters long and can consist of any UTF-8 characters.
  required final pulumi.Input<String> displayName,

  /// Customer-managed encryption key spec for a pipelineJob. If set, this PipelineJob and all of its sub-resources will be secured by this key.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1EncryptionSpecResponse
  >
  encryptionSpec,

  /// Pipeline end time.
  required final pulumi.Input<String> endTime,

  /// The error that occurred during pipeline execution. Only populated when the pipeline's state is FAILED or CANCELLED.
  required final pulumi.Input<GoogleRpcStatusResponseAiplatformV1beta1> error,

  /// The details of pipeline run. Not available in the list view.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1PipelineJobDetailResponse
  >
  jobDetail,

  /// The labels with user-defined metadata to organize PipelineJob. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. See https://goo.gl/xmQnxf for more information and examples of labels. Note there is some reserved label key for Vertex AI Pipelines. - `vertex-ai-pipelines-run-billing-id`, user set value will get overrided.
  required final pulumi.Input<Map<String, String>> labels,

  /// The resource name of the PipelineJob.
  required final pulumi.Input<String> name,

  /// The full name of the Compute Engine [network](/compute/docs/networks-and-firewalls#networks) to which the Pipeline Job's workload should be peered. For example, `projects/12345/global/networks/myVPC`. [Format](/compute/docs/reference/rest/v1/networks/insert) is of the form `projects/{project}/global/networks/{network}`. Where {project} is a project number, as in `12345`, and {network} is a network name. Private services access must already be configured for the network. Pipeline job will apply the network configuration to the Google Cloud resources being launched, if applied, such as Vertex AI Training or Dataflow job. If left unspecified, the workload is not peered with any network.
  required final pulumi.Input<String> network,

  /// The spec of the pipeline.
  required final pulumi.Input<Map<String, String>> pipelineSpec,

  /// A list of names for the reserved ip ranges under the VPC network that can be used for this Pipeline Job's workload. If set, we will deploy the Pipeline Job's workload within the provided ip ranges. Otherwise, the job will be deployed to any ip ranges under the provided VPC network. Example: ['vertex-ai-ip-range'].
  required final pulumi.Input<List<String>> reservedIpRanges,

  /// Runtime config of the pipeline.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1PipelineJobRuntimeConfigResponse
  >
  runtimeConfig,

  /// The schedule resource name. Only returned if the Pipeline is created by Schedule API.
  required final pulumi.Input<String> scheduleName,

  /// The service account that the pipeline workload runs as. If not specified, the Compute Engine default service account in the project will be used. See https://cloud.google.com/compute/docs/access/service-accounts#default_service_account Users starting the pipeline must have the `iam.serviceAccounts.actAs` permission on this service account.
  required final pulumi.Input<String> serviceAccount,

  /// Pipeline start time.
  required final pulumi.Input<String> startTime,

  /// The detailed state of the job.
  required final pulumi.Input<String> state,

  /// Pipeline template metadata. Will fill up fields if PipelineJob.template_uri is from supported template registry.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1PipelineTemplateMetadataResponse
  >
  templateMetadata,

  /// A template uri from where the PipelineJob.pipeline_spec, if empty, will be downloaded. Currently, only uri from Vertex Template Registry & Gallery is supported. Reference to https://cloud.google.com/vertex-ai/docs/pipelines/create-pipeline-template.
  required final pulumi.Input<String> templateUri,

  /// Timestamp when this PipelineJob was most recently updated.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'displayName': displayName,
      'encryptionSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1EncryptionSpecResponse,
            Map<String, dynamic>
          >(encryptionSpec, (value) => value.toMap()),
      'endTime': endTime,
      'error':
          pulumi.Input.mapInputValue<
            GoogleRpcStatusResponseAiplatformV1beta1,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'jobDetail':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1PipelineJobDetailResponse,
            Map<String, dynamic>
          >(jobDetail, (value) => value.toMap()),
      'labels': labels,
      'name': name,
      'network': network,
      'pipelineSpec': pipelineSpec,
      'reservedIpRanges': reservedIpRanges,
      'runtimeConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1PipelineJobRuntimeConfigResponse,
            Map<String, dynamic>
          >(runtimeConfig, (value) => value.toMap()),
      'scheduleName': scheduleName,
      'serviceAccount': serviceAccount,
      'startTime': startTime,
      'state': state,
      'templateMetadata':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1PipelineTemplateMetadataResponse,
            Map<String, dynamic>
          >(templateMetadata, (value) => value.toMap()),
      'templateUri': templateUri,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      encryptionSpec: pulumi.decodeObjectInput(
        map['encryptionSpec'],
        GoogleCloudAiplatformV1beta1EncryptionSpecResponse.fromMap,
      ),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      error: pulumi.decodeObjectInput(
        map['error'],
        GoogleRpcStatusResponseAiplatformV1beta1.fromMap,
      ),
      jobDetail: pulumi.decodeObjectInput(
        map['jobDetail'],
        GoogleCloudAiplatformV1beta1PipelineJobDetailResponse.fromMap,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      pipelineSpec: pulumi.decodeInput(
        map['pipelineSpec'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      reservedIpRanges: pulumi.decodeInput(
        map['reservedIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      runtimeConfig: pulumi.decodeObjectInput(
        map['runtimeConfig'],
        GoogleCloudAiplatformV1beta1PipelineJobRuntimeConfigResponse.fromMap,
      ),
      scheduleName: pulumi.decodeInput(
        map['scheduleName'],
        pulumi.decodeString,
      ),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      templateMetadata: pulumi.decodeObjectInput(
        map['templateMetadata'],
        GoogleCloudAiplatformV1beta1PipelineTemplateMetadataResponse.fromMap,
      ),
      templateUri: pulumi.decodeInput(map['templateUri'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
