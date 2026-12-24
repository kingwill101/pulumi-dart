// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'goldengate_connection_assignment_properties.dart';

/// {@template pulumi_oracledatabase_goldengate_connection_assignment_goldengate_connection_assignment_args_doc}
/// The set of arguments for GoldengateConnectionAssignment.
/// {@endtemplate}
/// {@macro pulumi_oracledatabase_goldengate_connection_assignment_goldengate_connection_assignment_args_doc}
class const GoldengateConnectionAssignmentArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Whether or not to allow Terraform to destroy the instance. Unless this field is set to false in Terraform state, a terraform destroy or pulumi up that would delete the instance will fail.
  final pulumi.Input<bool?>? deletionProtection,

  /// The display name for the GoldengateConnectionAssignment.
  final pulumi.Input<String?>? displayName,

  /// The ID of the GoldengateConnectionAssignment to create.
  required final pulumi.Input<String> goldengateConnectionAssignmentId,

  /// The labels or tags associated with the GoldengateConnectionAssignment.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The properties of a GoldengateConnectionAssignment.
  /// Structure is documented below.
  required final pulumi.Input<GoldengateConnectionAssignmentProperties>
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'displayName': ?displayName,
      'goldengateConnectionAssignmentId': goldengateConnectionAssignmentId,
      'labels': ?labels,
      'location': location,
      'project': ?project,
      'properties':
          pulumi.Input.mapInputValue<
            GoldengateConnectionAssignmentProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      goldengateConnectionAssignmentId: pulumi.decodeInput(
        map['goldengateConnectionAssignmentId'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        GoldengateConnectionAssignmentProperties.fromMap,
      ),
    );
  }
}
