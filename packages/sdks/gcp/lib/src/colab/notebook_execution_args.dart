// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notebook_execution_custom_environment_spec.dart';
import 'notebook_execution_dataform_repository_source.dart';
import 'notebook_execution_direct_notebook_source.dart';
import 'notebook_execution_gcs_notebook_source.dart';
import 'notebook_execution_workbench_runtime.dart';

/// {@template pulumi_colab_notebook_execution_notebook_execution_args_doc}
/// The set of arguments for NotebookExecution.
/// {@endtemplate}
/// {@macro pulumi_colab_notebook_execution_notebook_execution_args_doc}
class const NotebookExecutionArgs({
  /// Compute configuration to use for an execution job
  /// Structure is documented below.
  final pulumi.Input<NotebookExecutionCustomEnvironmentSpec?>?
  customEnvironmentSpec,

  /// The Dataform Repository containing the input notebook.
  /// Structure is documented below.
  final pulumi.Input<NotebookExecutionDataformRepositorySource?>?
  dataformRepositorySource,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The content of the input notebook in ipynb format.
  /// Structure is documented below.
  final pulumi.Input<NotebookExecutionDirectNotebookSource?>?
  directNotebookSource,

  /// Required. The display name of the Notebook Execution.
  required final pulumi.Input<String> displayName,

  /// Max running time of the execution job in seconds (default 86400s / 24 hrs).
  final pulumi.Input<String?>? executionTimeout,

  /// The user email to run the execution as.
  final pulumi.Input<String?>? executionUser,

  /// The Cloud Storage uri for the input notebook.
  /// Structure is documented below.
  final pulumi.Input<NotebookExecutionGcsNotebookSource?>? gcsNotebookSource,

  /// The Cloud Storage location to upload the result to. Format:`gs://bucket-name`
  required final pulumi.Input<String> gcsOutputUri,

  /// The name of the kernel to use during notebook execution. If unset, the default kernel is used.
  final pulumi.Input<String?>? kernelName,

  /// The location for the resource: https://cloud.google.com/colab/docs/locations
  required final pulumi.Input<String> location,

  /// User specified ID for the Notebook Execution Job
  final pulumi.Input<String?>? notebookExecutionJobId,

  /// The NotebookRuntimeTemplate to source compute configuration from.
  final pulumi.Input<String?>? notebookRuntimeTemplateResourceName,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The service account to run the execution as.
  final pulumi.Input<String?>? serviceAccount,

  /// Configuration for a Workbench Instances-based environment.
  /// Structure is documented below.
  final pulumi.Input<NotebookExecutionWorkbenchRuntime?>? workbenchRuntime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customEnvironmentSpec':
          ?pulumi.Input.mapOptionalInputValue<
            NotebookExecutionCustomEnvironmentSpec,
            Map<String, dynamic>
          >(customEnvironmentSpec, (value) => value.toMap()),
      'dataformRepositorySource':
          ?pulumi.Input.mapOptionalInputValue<
            NotebookExecutionDataformRepositorySource,
            Map<String, dynamic>
          >(dataformRepositorySource, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'directNotebookSource':
          ?pulumi.Input.mapOptionalInputValue<
            NotebookExecutionDirectNotebookSource,
            Map<String, dynamic>
          >(directNotebookSource, (value) => value.toMap()),
      'displayName': displayName,
      'executionTimeout': ?executionTimeout,
      'executionUser': ?executionUser,
      'gcsNotebookSource':
          ?pulumi.Input.mapOptionalInputValue<
            NotebookExecutionGcsNotebookSource,
            Map<String, dynamic>
          >(gcsNotebookSource, (value) => value.toMap()),
      'gcsOutputUri': gcsOutputUri,
      'kernelName': ?kernelName,
      'location': location,
      'notebookExecutionJobId': ?notebookExecutionJobId,
      'notebookRuntimeTemplateResourceName':
          ?notebookRuntimeTemplateResourceName,
      'project': ?project,
      'serviceAccount': ?serviceAccount,
      'workbenchRuntime':
          ?pulumi.Input.mapOptionalInputValue<
            NotebookExecutionWorkbenchRuntime,
            Map<String, dynamic>
          >(workbenchRuntime, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customEnvironmentSpec: pulumi.decodeOptionalObjectInput(
        map['customEnvironmentSpec'],
        NotebookExecutionCustomEnvironmentSpec.fromMap,
      ),
      dataformRepositorySource: pulumi.decodeOptionalObjectInput(
        map['dataformRepositorySource'],
        NotebookExecutionDataformRepositorySource.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      directNotebookSource: pulumi.decodeOptionalObjectInput(
        map['directNotebookSource'],
        NotebookExecutionDirectNotebookSource.fromMap,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      executionTimeout: pulumi.decodeOptionalInput(
        map['executionTimeout'],
        pulumi.decodeString,
      ),
      executionUser: pulumi.decodeOptionalInput(
        map['executionUser'],
        pulumi.decodeString,
      ),
      gcsNotebookSource: pulumi.decodeOptionalObjectInput(
        map['gcsNotebookSource'],
        NotebookExecutionGcsNotebookSource.fromMap,
      ),
      gcsOutputUri: pulumi.decodeInput(
        map['gcsOutputUri'],
        pulumi.decodeString,
      ),
      kernelName: pulumi.decodeOptionalInput(
        map['kernelName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      notebookExecutionJobId: pulumi.decodeOptionalInput(
        map['notebookExecutionJobId'],
        pulumi.decodeString,
      ),
      notebookRuntimeTemplateResourceName: pulumi.decodeOptionalInput(
        map['notebookRuntimeTemplateResourceName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      workbenchRuntime: pulumi.decodeOptionalObjectInput(
        map['workbenchRuntime'],
        NotebookExecutionWorkbenchRuntime.fromMap,
      ),
    );
  }
}
