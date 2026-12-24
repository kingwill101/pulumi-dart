// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_machine_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_network_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_notebook_euc_config_response.dart';
import 'google_cloud_aiplatform_v1beta1_notebook_idle_shutdown_config_response.dart';
import 'google_cloud_aiplatform_v1beta1_persistent_disk_spec_response.dart';

/// Result data returned by getNotebookRuntimeTemplate.
class const GetNotebookRuntimeTemplateAiplatformV1beta1Result({
  /// Timestamp when this NotebookRuntimeTemplate was created.
  final String? createTime,

  /// Optional. The specification of persistent disk attached to the runtime as data disk storage.
  final GoogleCloudAiplatformV1beta1PersistentDiskSpecResponse?
  dataPersistentDiskSpec,

  /// The description of the NotebookRuntimeTemplate.
  final String? description,

  /// The display name of the NotebookRuntimeTemplate. The name can be up to 128 characters long and can consist of any UTF-8 characters.
  final String? displayName,

  /// Used to perform consistent read-modify-write updates. If not set, a blind "overwrite" update happens.
  final String? etag,

  /// EUC configuration of the NotebookRuntimeTemplate.
  final GoogleCloudAiplatformV1beta1NotebookEucConfigResponse? eucConfig,

  /// The idle shutdown configuration of NotebookRuntimeTemplate. This config will only be set when idle shutdown is enabled.
  final GoogleCloudAiplatformV1beta1NotebookIdleShutdownConfigResponse?
  idleShutdownConfig,

  /// The default template to use if not specified.
  final bool? isDefault,

  /// The labels with user-defined metadata to organize the NotebookRuntimeTemplates. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. See https://goo.gl/xmQnxf for more information and examples of labels.
  final Map<String, String>? labels,

  /// Optional. Immutable. The specification of a single machine for the template.
  final GoogleCloudAiplatformV1beta1MachineSpecResponse? machineSpec,

  /// The resource name of the NotebookRuntimeTemplate.
  final String? name,

  /// Optional. Network spec.
  final GoogleCloudAiplatformV1beta1NetworkSpecResponse? networkSpec,

  /// Optional. Immutable. The type of the notebook runtime template.
  final String? notebookRuntimeType,

  /// The service account that the runtime workload runs as. You can use any service account within the same project, but you must have the service account user permission to use the instance. If not specified, the [Compute Engine default service account](https://cloud.google.com/compute/docs/access/service-accounts#default_service_account) is used.
  final String? serviceAccount,

  /// Timestamp when this NotebookRuntimeTemplate was most recently updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'dataPersistentDiskSpec': ?dataPersistentDiskSpec?.toMap(),
      'description': ?description,
      'displayName': ?displayName,
      'etag': ?etag,
      'eucConfig': ?eucConfig?.toMap(),
      'idleShutdownConfig': ?idleShutdownConfig?.toMap(),
      'isDefault': ?isDefault,
      'labels': ?labels,
      'machineSpec': ?machineSpec?.toMap(),
      'name': ?name,
      'networkSpec': ?networkSpec?.toMap(),
      'notebookRuntimeType': ?notebookRuntimeType,
      'serviceAccount': ?serviceAccount,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dataPersistentDiskSpec: pulumi.decodeNullableObject(
        map['dataPersistentDiskSpec'],
        GoogleCloudAiplatformV1beta1PersistentDiskSpecResponse.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      eucConfig: pulumi.decodeNullableObject(
        map['eucConfig'],
        GoogleCloudAiplatformV1beta1NotebookEucConfigResponse.fromMap,
      ),
      idleShutdownConfig: pulumi.decodeNullableObject(
        map['idleShutdownConfig'],
        GoogleCloudAiplatformV1beta1NotebookIdleShutdownConfigResponse.fromMap,
      ),
      isDefault: pulumi.decodeOptional(map['isDefault'], pulumi.decodeBool),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      machineSpec: pulumi.decodeNullableObject(
        map['machineSpec'],
        GoogleCloudAiplatformV1beta1MachineSpecResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkSpec: pulumi.decodeNullableObject(
        map['networkSpec'],
        GoogleCloudAiplatformV1beta1NetworkSpecResponse.fromMap,
      ),
      notebookRuntimeType: pulumi.decodeOptional(
        map['notebookRuntimeType'],
        pulumi.decodeString,
      ),
      serviceAccount: pulumi.decodeOptional(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
