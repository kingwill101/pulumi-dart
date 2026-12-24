// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'unit_maintenance.dart';

/// {@template pulumi_saasruntime_unit_unit_args_doc}
/// The set of arguments for Unit.
/// {@endtemplate}
/// {@macro pulumi_saasruntime_unit_unit_args_doc}
class const UnitArgs({
  /// Annotations is an unstructured key-value map stored with a resource that
  /// may be set by external tools to store and retrieve arbitrary metadata.
  /// They are not queryable and should be preserved when modifying objects.
  /// More info: https://kubernetes.io/docs/user-guide/annotations
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Reference to the App Hub Application this Unit belongs to, in the format
  /// `projects/{project}/locations/{location}/applications/{application}`.
  /// All resources deployed in this Unit are associated with the specified
  /// Application. If empty, the service sets it during any UnitOperation
  /// when the UnitKind has `app_params.group` and App Hub is enabled.
  final pulumi.Input<String?>? application,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The labels on the resource, which can be used for categorization.
  /// similar to Kubernetes resource labels.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// Captures requested directives for performing future maintenance on the
  /// unit. This includes a request for the unit to skip maintenance for a period
  /// of time and remain pinned to its current release as well as controls for
  /// postponing maintenance scheduled in future.
  /// Structure is documented below.
  final pulumi.Input<UnitMaintenance?>? maintenance,

  /// Indicates whether the Unit life cycle is controlled
  /// by the user or by the system.
  /// Immutable once created.
  /// Possible values:
  /// MANAGEMENT_MODE_USER
  /// MANAGEMENT_MODE_SYSTEM
  final pulumi.Input<String?>? managementMode,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Reference to the Saas Tenant resource this unit belongs to. This for
  /// example informs the maintenance policies to use for scheduling future
  /// updates on a unit. (optional and immutable once created)
  final pulumi.Input<String?>? tenant,

  /// The ID value for the new unit.
  required final pulumi.Input<String> unitId,

  /// Reference to the UnitKind this Unit belongs to. Immutable once set.
  final pulumi.Input<String?>? unitKind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'application': ?application,
      'deletionPolicy': ?deletionPolicy,
      'labels': ?labels,
      'location': location,
      'maintenance':
          ?pulumi.Input.mapOptionalInputValue<
            UnitMaintenance,
            Map<String, dynamic>
          >(maintenance, (value) => value.toMap()),
      'managementMode': ?managementMode,
      'project': ?project,
      'tenant': ?tenant,
      'unitId': unitId,
      'unitKind': ?unitKind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      application: pulumi.decodeOptionalInput(
        map['application'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      maintenance: pulumi.decodeOptionalObjectInput(
        map['maintenance'],
        UnitMaintenance.fromMap,
      ),
      managementMode: pulumi.decodeOptionalInput(
        map['managementMode'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tenant: pulumi.decodeOptionalInput(map['tenant'], pulumi.decodeString),
      unitId: pulumi.decodeInput(map['unitId'], pulumi.decodeString),
      unitKind: pulumi.decodeOptionalInput(
        map['unitKind'],
        pulumi.decodeString,
      ),
    );
  }
}
