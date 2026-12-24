// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'machine_image_machine_image_encryption_key.dart';
import 'machine_image_params.dart';

/// Input properties used for looking up and filtering MachineImage resources.
class const MachineImageState({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A text description of the resource.
  final pulumi.Input<String?>? description,

  /// Specify this to create an application consistent machine image by informing the OS to prepare for the snapshot process.
  /// Currently only supported on Windows instances using the Volume Shadow Copy Service (VSS).
  final pulumi.Input<bool?>? guestFlush,

  /// Encrypts the machine image using a customer-supplied encryption key.
  /// After you encrypt a machine image with a customer-supplied key, you must
  /// provide the same key if you use the machine image later (e.g. to create a
  /// instance from the image)
  /// Structure is documented below.
  final pulumi.Input<MachineImageMachineImageEncryptionKey?>?
  machineImageEncryptionKey,

  /// Name of the resource.
  final pulumi.Input<String?>? name,

  /// Additional params passed with the request, but not persisted as part of resource payload.
  /// Structure is documented below.
  final pulumi.Input<MachineImageParams?>? params,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The URI of the created resource.
  final pulumi.Input<String?>? selfLink,

  /// The source instance used to create the machine image. You can provide this as a partial or full URL to the resource.
  final pulumi.Input<String?>? sourceInstance,

  /// The regional or multi-regional Cloud Storage bucket location where the machine image is stored.
  final pulumi.Input<List<String>?>? storageLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'guestFlush': ?guestFlush,
      'machineImageEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            MachineImageMachineImageEncryptionKey,
            Map<String, dynamic>
          >(machineImageEncryptionKey, (value) => value.toMap()),
      'name': ?name,
      'params':
          ?pulumi.Input.mapOptionalInputValue<
            MachineImageParams,
            Map<String, dynamic>
          >(params, (value) => value.toMap()),
      'project': ?project,
      'selfLink': ?selfLink,
      'sourceInstance': ?sourceInstance,
      'storageLocations': ?storageLocations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      guestFlush: pulumi.decodeOptionalInput(
        map['guestFlush'],
        pulumi.decodeBool,
      ),
      machineImageEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['machineImageEncryptionKey'],
        MachineImageMachineImageEncryptionKey.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      params: pulumi.decodeOptionalObjectInput(
        map['params'],
        MachineImageParams.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      sourceInstance: pulumi.decodeOptionalInput(
        map['sourceInstance'],
        pulumi.decodeString,
      ),
      storageLocations: pulumi.decodeOptionalInput(
        map['storageLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
