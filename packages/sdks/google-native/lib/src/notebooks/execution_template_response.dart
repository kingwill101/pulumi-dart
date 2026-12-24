// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataproc_parameters_response.dart';
import 'scheduler_accelerator_config_response.dart';
import 'vertex_aiparameters_response.dart';

/// The description a notebook execution workload.
class const ExecutionTemplateResponse({
  /// Configuration (count and accelerator type) for hardware running notebook execution.
  required final pulumi.Input<SchedulerAcceleratorConfigResponse>
  acceleratorConfig,

  /// Container Image URI to a DLVM Example: 'gcr.io/deeplearning-platform-release/base-cu100' More examples can be found at: https://cloud.google.com/ai-platform/deep-learning-containers/docs/choosing-container
  required final pulumi.Input<String> containerImageUri,

  /// Parameters used in Dataproc JobType executions.
  required final pulumi.Input<DataprocParametersResponse> dataprocParameters,

  /// Path to the notebook file to execute. Must be in a Google Cloud Storage bucket. Format: `gs://{bucket_name}/{folder}/{notebook_file_name}` Ex: `gs://notebook_user/scheduled_notebooks/sentiment_notebook.ipynb`
  required final pulumi.Input<String> inputNotebookFile,

  /// The type of Job to be used on this execution.
  required final pulumi.Input<String> jobType,

  /// Name of the kernel spec to use. This must be specified if the kernel spec name on the execution target does not match the name in the input notebook file.
  required final pulumi.Input<String> kernelSpec,

  /// Labels for execution. If execution is scheduled, a field included will be 'nbs-scheduled'. Otherwise, it is an immediate execution, and an included field will be 'nbs-immediate'. Use fields to efficiently index between various types of executions.
  required final pulumi.Input<Map<String, String>> labels,

  /// Specifies the type of virtual machine to use for your training job's master worker. You must specify this field when `scaleTier` is set to `CUSTOM`. You can use certain Compute Engine machine types directly in this field. The following types are supported: - `n1-standard-4` - `n1-standard-8` - `n1-standard-16` - `n1-standard-32` - `n1-standard-64` - `n1-standard-96` - `n1-highmem-2` - `n1-highmem-4` - `n1-highmem-8` - `n1-highmem-16` - `n1-highmem-32` - `n1-highmem-64` - `n1-highmem-96` - `n1-highcpu-16` - `n1-highcpu-32` - `n1-highcpu-64` - `n1-highcpu-96` Alternatively, you can use the following legacy machine types: - `standard` - `large_model` - `complex_model_s` - `complex_model_m` - `complex_model_l` - `standard_gpu` - `complex_model_m_gpu` - `complex_model_l_gpu` - `standard_p100` - `complex_model_m_p100` - `standard_v100` - `large_model_v100` - `complex_model_m_v100` - `complex_model_l_v100` Finally, if you want to use a TPU for training, specify `cloud_tpu` in this field. Learn more about the [special configuration options for training with TPU](https://cloud.google.com/ai-platform/training/docs/using-tpus#configuring_a_custom_tpu_machine).
  required final pulumi.Input<String> masterType,

  /// Path to the notebook folder to write to. Must be in a Google Cloud Storage bucket path. Format: `gs://{bucket_name}/{folder}` Ex: `gs://notebook_user/scheduled_notebooks`
  required final pulumi.Input<String> outputNotebookFolder,

  /// Parameters used within the 'input_notebook_file' notebook.
  required final pulumi.Input<String> parameters,

  /// Parameters to be overridden in the notebook during execution. Ref https://papermill.readthedocs.io/en/latest/usage-parameterize.html on how to specifying parameters in the input notebook and pass them here in an YAML file. Ex: `gs://notebook_user/scheduled_notebooks/sentiment_notebook_params.yaml`
  required final pulumi.Input<String> paramsYamlFile,

  /// Scale tier of the hardware used for notebook execution. DEPRECATED Will be discontinued. As right now only CUSTOM is supported.
  required final pulumi.Input<String> scaleTier,

  /// The email address of a service account to use when running the execution. You must have the `iam.serviceAccounts.actAs` permission for the specified service account.
  required final pulumi.Input<String> serviceAccount,

  /// The name of a Vertex AI [Tensorboard] resource to which this execution will upload Tensorboard logs. Format: `projects/{project}/locations/{location}/tensorboards/{tensorboard}`
  required final pulumi.Input<String> tensorboard,

  /// Parameters used in Vertex AI JobType executions.
  required final pulumi.Input<VertexAIParametersResponse> vertexAiParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorConfig':
          pulumi.Input.mapInputValue<
            SchedulerAcceleratorConfigResponse,
            Map<String, dynamic>
          >(acceleratorConfig, (value) => value.toMap()),
      'containerImageUri': containerImageUri,
      'dataprocParameters':
          pulumi.Input.mapInputValue<
            DataprocParametersResponse,
            Map<String, dynamic>
          >(dataprocParameters, (value) => value.toMap()),
      'inputNotebookFile': inputNotebookFile,
      'jobType': jobType,
      'kernelSpec': kernelSpec,
      'labels': labels,
      'masterType': masterType,
      'outputNotebookFolder': outputNotebookFolder,
      'parameters': parameters,
      'paramsYamlFile': paramsYamlFile,
      'scaleTier': scaleTier,
      'serviceAccount': serviceAccount,
      'tensorboard': tensorboard,
      'vertexAiParameters':
          pulumi.Input.mapInputValue<
            VertexAIParametersResponse,
            Map<String, dynamic>
          >(vertexAiParameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorConfig: pulumi.decodeObjectInput(
        map['acceleratorConfig'],
        SchedulerAcceleratorConfigResponse.fromMap,
      ),
      containerImageUri: pulumi.decodeInput(
        map['containerImageUri'],
        pulumi.decodeString,
      ),
      dataprocParameters: pulumi.decodeObjectInput(
        map['dataprocParameters'],
        DataprocParametersResponse.fromMap,
      ),
      inputNotebookFile: pulumi.decodeInput(
        map['inputNotebookFile'],
        pulumi.decodeString,
      ),
      jobType: pulumi.decodeInput(map['jobType'], pulumi.decodeString),
      kernelSpec: pulumi.decodeInput(map['kernelSpec'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      masterType: pulumi.decodeInput(map['masterType'], pulumi.decodeString),
      outputNotebookFolder: pulumi.decodeInput(
        map['outputNotebookFolder'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeInput(map['parameters'], pulumi.decodeString),
      paramsYamlFile: pulumi.decodeInput(
        map['paramsYamlFile'],
        pulumi.decodeString,
      ),
      scaleTier: pulumi.decodeInput(map['scaleTier'], pulumi.decodeString),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      tensorboard: pulumi.decodeInput(map['tensorboard'], pulumi.decodeString),
      vertexAiParameters: pulumi.decodeObjectInput(
        map['vertexAiParameters'],
        VertexAIParametersResponse.fromMap,
      ),
    );
  }
}
