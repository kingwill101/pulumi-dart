// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'goldengate_deployment_properties.dart';

/// {@template pulumi_oracledatabase_goldengate_deployment_goldengate_deployment_args_doc}
/// The set of arguments for GoldengateDeployment.
/// {@endtemplate}
/// {@macro pulumi_oracledatabase_goldengate_deployment_goldengate_deployment_args_doc}
class const GoldengateDeploymentArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to PREVENT.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The display name for the GoldengateDeployment.
  required final pulumi.Input<String> displayName,

  /// The GCP Oracle zone where Oracle GoldengateDeployment is hosted.
  /// Example: us-east4-b-r2.
  /// If not specified, the system will pick a zone based on availability.
  final pulumi.Input<String?>? gcpOracleZone,

  /// The ID of the GoldengateDeployment to create. This value is
  /// restricted to (^a-z?$) and must be a maximum of
  /// 63 characters in length. The value must start with a letter and end with a
  /// letter or a number.
  required final pulumi.Input<String> goldengateDeploymentId,

  /// The labels or tags associated with the GoldengateDeployment.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The name of the OdbNetwork associated with the GoldengateDeployment.
  final pulumi.Input<String?>? odbNetwork,

  /// The name of the OdbSubnet associated with the GoldengateDeployment for IP
  /// allocation.
  required final pulumi.Input<String> odbSubnet,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Properties of GoldengateDeployment.
  /// Structure is documented below.
  required final pulumi.Input<GoldengateDeploymentProperties> properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'displayName': displayName,
      'gcpOracleZone': ?gcpOracleZone,
      'goldengateDeploymentId': goldengateDeploymentId,
      'labels': ?labels,
      'location': location,
      'odbNetwork': ?odbNetwork,
      'odbSubnet': odbSubnet,
      'project': ?project,
      'properties':
          pulumi.Input.mapInputValue<
            GoldengateDeploymentProperties,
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
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      gcpOracleZone: pulumi.decodeOptionalInput(
        map['gcpOracleZone'],
        pulumi.decodeString,
      ),
      goldengateDeploymentId: pulumi.decodeInput(
        map['goldengateDeploymentId'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      odbNetwork: pulumi.decodeOptionalInput(
        map['odbNetwork'],
        pulumi.decodeString,
      ),
      odbSubnet: pulumi.decodeInput(map['odbSubnet'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        GoldengateDeploymentProperties.fromMap,
      ),
    );
  }
}
