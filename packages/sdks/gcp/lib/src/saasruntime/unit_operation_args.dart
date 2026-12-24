// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'unit_operation_provision.dart';
import 'unit_operation_upgrade.dart';

/// {@template pulumi_saasruntime_unit_operation_unit_operation_args_doc}
/// The set of arguments for UnitOperation.
/// {@endtemplate}
/// {@macro pulumi_saasruntime_unit_operation_unit_operation_args_doc}
class const UnitOperationArgs({
  /// Annotations is an unstructured key-value map stored with a resource that
  /// may be set by external tools to store and retrieve arbitrary metadata.
  /// They are not queryable and should be preserved when modifying objects.
  /// More info: https://kubernetes.io/docs/user-guide/annotations
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Deprovision is the unit operation that deprovision the underlying
  /// resources represented by a Unit. Can only execute if the Unit is currently
  /// provisioned.
  final pulumi.Input<Map<String, dynamic>?>? deprovision,

  /// The labels on the resource, which can be used for categorization.
  /// similar to Kubernetes resource labels.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Provision is the unit operation that provision the underlying resources
  /// represented by a Unit. Can only execute if the Unit is not currently
  /// provisioned.
  /// Structure is documented below.
  final pulumi.Input<UnitOperationProvision?>? provision,

  /// The Unit a given UnitOperation will act upon.
  required final pulumi.Input<String> unit,

  /// The ID value for the new unit operation.
  required final pulumi.Input<String> unitOperationId,

  /// Upgrade is the unit operation that upgrades a provisioned unit, which may
  /// also include the underlying resources represented by a Unit. Can only execute
  /// if the Unit is currently provisioned.
  /// Structure is documented below.
  final pulumi.Input<UnitOperationUpgrade?>? upgrade,

  /// If true, wait for the UnitOperation to reach a terminal state (SUCCEEDED, FAILED, CANCELLED)
  /// before completing the apply.
  final pulumi.Input<bool?>? waitForCompletion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'deletionPolicy': ?deletionPolicy,
      'deprovision': ?deprovision,
      'labels': ?labels,
      'location': location,
      'project': ?project,
      'provision':
          ?pulumi.Input.mapOptionalInputValue<
            UnitOperationProvision,
            Map<String, dynamic>
          >(provision, (value) => value.toMap()),
      'unit': unit,
      'unitOperationId': unitOperationId,
      'upgrade':
          ?pulumi.Input.mapOptionalInputValue<
            UnitOperationUpgrade,
            Map<String, dynamic>
          >(upgrade, (value) => value.toMap()),
      'waitForCompletion': ?waitForCompletion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deprovision: pulumi.decodeOptionalInput(
        map['deprovision'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      provision: pulumi.decodeOptionalObjectInput(
        map['provision'],
        UnitOperationProvision.fromMap,
      ),
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
      unitOperationId: pulumi.decodeInput(
        map['unitOperationId'],
        pulumi.decodeString,
      ),
      upgrade: pulumi.decodeOptionalObjectInput(
        map['upgrade'],
        UnitOperationUpgrade.fromMap,
      ),
      waitForCompletion: pulumi.decodeOptionalInput(
        map['waitForCompletion'],
        pulumi.decodeBool,
      ),
    );
  }
}
