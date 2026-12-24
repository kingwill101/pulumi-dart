// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exadb_vm_cluster_properties.dart';

/// {@template pulumi_oracledatabase_exadb_vm_cluster_exadb_vm_cluster_args_doc}
/// The set of arguments for ExadbVmCluster.
/// {@endtemplate}
/// {@macro pulumi_oracledatabase_exadb_vm_cluster_exadb_vm_cluster_args_doc}
class const ExadbVmClusterArgs({
  /// The name of the backup OdbSubnet associated with the ExadbVmCluster.
  /// Format:
  /// projects/{project}/locations/{location}/odbNetworks/{odb_network}/odbSubnets/{odb_subnet}
  required final pulumi.Input<String> backupOdbSubnet,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Whether or not to allow Terraform to destroy the instance. Unless this field is set to false in Terraform state, a terraform destroy or pulumi up that would delete the instance will fail.
  final pulumi.Input<bool?>? deletionProtection,

  /// The display name for the ExadbVmCluster. The name does not have to
  /// be unique within your project. The name must be 1-255 characters long and
  /// can only contain alphanumeric characters.
  required final pulumi.Input<String> displayName,

  /// The ID of the ExadbVmCluster to create. This value is
  /// restricted to (^a-z?$) and must be a maximum of
  /// 63 characters in length. The value must start with a letter and end with a
  /// letter or a number.
  required final pulumi.Input<String> exadbVmClusterId,

  /// The labels or tags associated with the ExadbVmCluster.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The name of the OdbNetwork associated with the ExadbVmCluster.
  /// Format: projects/{project}/locations/{location}/odbNetworks/{odb_network}
  /// It is optional but if specified, this should match the parent ODBNetwork of
  /// the OdbSubnet.
  final pulumi.Input<String?>? odbNetwork,

  /// The name of the OdbSubnet associated with the ExadbVmCluster for IP
  /// allocation. Format:
  /// projects/{project}/locations/{location}/odbNetworks/{odb_network}/odbSubnets/{odb_subnet}
  required final pulumi.Input<String> odbSubnet,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The properties of an ExadbVmCluster.
  /// Structure is documented below.
  required final pulumi.Input<ExadbVmClusterProperties> properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupOdbSubnet': backupOdbSubnet,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'displayName': displayName,
      'exadbVmClusterId': exadbVmClusterId,
      'labels': ?labels,
      'location': location,
      'odbNetwork': ?odbNetwork,
      'odbSubnet': odbSubnet,
      'project': ?project,
      'properties':
          pulumi.Input.mapInputValue<
            ExadbVmClusterProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupOdbSubnet: pulumi.decodeInput(
        map['backupOdbSubnet'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      exadbVmClusterId: pulumi.decodeInput(
        map['exadbVmClusterId'],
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
        ExadbVmClusterProperties.fromMap,
      ),
    );
  }
}
