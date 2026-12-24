// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1_machine_spec.dart';
import 'google_cloud_aiplatform_v1_network_spec.dart';
import 'google_cloud_aiplatform_v1_notebook_euc_config.dart';
import 'google_cloud_aiplatform_v1_notebook_idle_shutdown_config.dart';
import 'google_cloud_aiplatform_v1_persistent_disk_spec.dart';
import 'notebook_runtime_template_notebook_runtime_type.dart';

/// {@template pulumi_aiplatform_v1_notebook_runtime_template_args_doc}
/// The set of arguments for NotebookRuntimeTemplate.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1_notebook_runtime_template_args_doc}
class const NotebookRuntimeTemplateArgs({
  /// Optional. The specification of persistent disk attached to the runtime as data disk storage.
  final pulumi.Input<GoogleCloudAiplatformV1PersistentDiskSpec?>?
  dataPersistentDiskSpec,

  /// The description of the NotebookRuntimeTemplate.
  final pulumi.Input<String?>? description,

  /// The display name of the NotebookRuntimeTemplate. The name can be up to 128 characters long and can consist of any UTF-8 characters.
  required final pulumi.Input<String> displayName,

  /// Used to perform consistent read-modify-write updates. If not set, a blind "overwrite" update happens.
  final pulumi.Input<String?>? etag,

  /// EUC configuration of the NotebookRuntimeTemplate.
  final pulumi.Input<GoogleCloudAiplatformV1NotebookEucConfig?>? eucConfig,

  /// The idle shutdown configuration of NotebookRuntimeTemplate. This config will only be set when idle shutdown is enabled.
  final pulumi.Input<GoogleCloudAiplatformV1NotebookIdleShutdownConfig?>?
  idleShutdownConfig,

  /// The labels with user-defined metadata to organize the NotebookRuntimeTemplates. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. See https://goo.gl/xmQnxf for more information and examples of labels.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Optional. Immutable. The specification of a single machine for the template.
  final pulumi.Input<GoogleCloudAiplatformV1MachineSpec?>? machineSpec,

  /// Optional. Network spec.
  final pulumi.Input<GoogleCloudAiplatformV1NetworkSpec?>? networkSpec,

  /// Optional. User specified ID for the notebook runtime template.
  final pulumi.Input<String?>? notebookRuntimeTemplateId,

  /// Optional. Immutable. The type of the notebook runtime template.
  final pulumi.Input<NotebookRuntimeTemplateNotebookRuntimeType?>?
  notebookRuntimeType,
  final pulumi.Input<String?>? project,

  /// The service account that the runtime workload runs as. You can use any service account within the same project, but you must have the service account user permission to use the instance. If not specified, the [Compute Engine default service account](https://cloud.google.com/compute/docs/access/service-accounts#default_service_account) is used.
  final pulumi.Input<String?>? serviceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPersistentDiskSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1PersistentDiskSpec,
            Map<String, dynamic>
          >(dataPersistentDiskSpec, (value) => value.toMap()),
      'description': ?description,
      'displayName': displayName,
      'etag': ?etag,
      'eucConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1NotebookEucConfig,
            Map<String, dynamic>
          >(eucConfig, (value) => value.toMap()),
      'idleShutdownConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1NotebookIdleShutdownConfig,
            Map<String, dynamic>
          >(idleShutdownConfig, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'machineSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1MachineSpec,
            Map<String, dynamic>
          >(machineSpec, (value) => value.toMap()),
      'networkSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1NetworkSpec,
            Map<String, dynamic>
          >(networkSpec, (value) => value.toMap()),
      'notebookRuntimeTemplateId': ?notebookRuntimeTemplateId,
      'notebookRuntimeType':
          ?pulumi.Input.mapOptionalInputValue<
            NotebookRuntimeTemplateNotebookRuntimeType,
            String
          >(notebookRuntimeType, (value) => value.wireValue),
      'project': ?project,
      'serviceAccount': ?serviceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPersistentDiskSpec: pulumi.decodeOptionalObjectInput(
        map['dataPersistentDiskSpec'],
        GoogleCloudAiplatformV1PersistentDiskSpec.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      eucConfig: pulumi.decodeOptionalObjectInput(
        map['eucConfig'],
        GoogleCloudAiplatformV1NotebookEucConfig.fromMap,
      ),
      idleShutdownConfig: pulumi.decodeOptionalObjectInput(
        map['idleShutdownConfig'],
        GoogleCloudAiplatformV1NotebookIdleShutdownConfig.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      machineSpec: pulumi.decodeOptionalObjectInput(
        map['machineSpec'],
        GoogleCloudAiplatformV1MachineSpec.fromMap,
      ),
      networkSpec: pulumi.decodeOptionalObjectInput(
        map['networkSpec'],
        GoogleCloudAiplatformV1NetworkSpec.fromMap,
      ),
      notebookRuntimeTemplateId: pulumi.decodeOptionalInput(
        map['notebookRuntimeTemplateId'],
        pulumi.decodeString,
      ),
      notebookRuntimeType: pulumi.decodeEnumOptionalInput(
        map['notebookRuntimeType'],
        NotebookRuntimeTemplateNotebookRuntimeType.fromValue,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
