// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'runtime_template_data_persistent_disk_spec.dart';
import 'runtime_template_encryption_spec.dart';
import 'runtime_template_euc_config.dart';
import 'runtime_template_idle_shutdown_config.dart';
import 'runtime_template_machine_spec.dart';
import 'runtime_template_network_spec.dart';
import 'runtime_template_shielded_vm_config.dart';
import 'runtime_template_software_config.dart';

/// Input properties used for looking up and filtering RuntimeTemplate resources.
class const RuntimeTemplateState({
  /// The configuration for the data disk of the runtime.
  /// Structure is documented below.
  final pulumi.Input<RuntimeTemplateDataPersistentDiskSpec?>?
  dataPersistentDiskSpec,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The description of the Runtime Template.
  final pulumi.Input<String?>? description,

  /// Required. The display name of the Runtime Template.
  final pulumi.Input<String?>? displayName,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Customer-managed encryption key spec for the notebook runtime.
  /// Structure is documented below.
  final pulumi.Input<RuntimeTemplateEncryptionSpec?>? encryptionSpec,

  /// EUC configuration of the NotebookRuntimeTemplate.
  /// Structure is documented below.
  final pulumi.Input<RuntimeTemplateEucConfig?>? eucConfig,

  /// Notebook Idle Shutdown configuration for the runtime.
  /// Structure is documented below.
  final pulumi.Input<RuntimeTemplateIdleShutdownConfig?>? idleShutdownConfig,

  /// Labels to identify and group the runtime template.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location for the resource: https://cloud.google.com/colab/docs/locations
  final pulumi.Input<String?>? location,

  /// 'The machine configuration of the runtime.'
  /// Structure is documented below.
  final pulumi.Input<RuntimeTemplateMachineSpec?>? machineSpec,

  /// The resource name of the Runtime Template
  final pulumi.Input<String?>? name,

  /// The network configuration for the runtime.
  /// Structure is documented below.
  final pulumi.Input<RuntimeTemplateNetworkSpec?>? networkSpec,

  /// Applies the given Compute Engine tags to the runtime.
  final pulumi.Input<List<String>?>? networkTags,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Runtime Shielded VM spec.
  /// Structure is documented below.
  final pulumi.Input<RuntimeTemplateShieldedVmConfig?>? shieldedVmConfig,

  /// The notebook software configuration of the notebook runtime.
  /// Structure is documented below.
  final pulumi.Input<RuntimeTemplateSoftwareConfig?>? softwareConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPersistentDiskSpec':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeTemplateDataPersistentDiskSpec,
            Map<String, dynamic>
          >(dataPersistentDiskSpec, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'effectiveLabels': ?effectiveLabels,
      'encryptionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeTemplateEncryptionSpec,
            Map<String, dynamic>
          >(encryptionSpec, (value) => value.toMap()),
      'eucConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeTemplateEucConfig,
            Map<String, dynamic>
          >(eucConfig, (value) => value.toMap()),
      'idleShutdownConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeTemplateIdleShutdownConfig,
            Map<String, dynamic>
          >(idleShutdownConfig, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'machineSpec':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeTemplateMachineSpec,
            Map<String, dynamic>
          >(machineSpec, (value) => value.toMap()),
      'name': ?name,
      'networkSpec':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeTemplateNetworkSpec,
            Map<String, dynamic>
          >(networkSpec, (value) => value.toMap()),
      'networkTags': ?networkTags,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'shieldedVmConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeTemplateShieldedVmConfig,
            Map<String, dynamic>
          >(shieldedVmConfig, (value) => value.toMap()),
      'softwareConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeTemplateSoftwareConfig,
            Map<String, dynamic>
          >(softwareConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPersistentDiskSpec: pulumi.decodeOptionalObjectInput(
        map['dataPersistentDiskSpec'],
        RuntimeTemplateDataPersistentDiskSpec.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      encryptionSpec: pulumi.decodeOptionalObjectInput(
        map['encryptionSpec'],
        RuntimeTemplateEncryptionSpec.fromMap,
      ),
      eucConfig: pulumi.decodeOptionalObjectInput(
        map['eucConfig'],
        RuntimeTemplateEucConfig.fromMap,
      ),
      idleShutdownConfig: pulumi.decodeOptionalObjectInput(
        map['idleShutdownConfig'],
        RuntimeTemplateIdleShutdownConfig.fromMap,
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
        RuntimeTemplateMachineSpec.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkSpec: pulumi.decodeOptionalObjectInput(
        map['networkSpec'],
        RuntimeTemplateNetworkSpec.fromMap,
      ),
      networkTags: pulumi.decodeOptionalInput(
        map['networkTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      shieldedVmConfig: pulumi.decodeOptionalObjectInput(
        map['shieldedVmConfig'],
        RuntimeTemplateShieldedVmConfig.fromMap,
      ),
      softwareConfig: pulumi.decodeOptionalObjectInput(
        map['softwareConfig'],
        RuntimeTemplateSoftwareConfig.fromMap,
      ),
    );
  }
}
