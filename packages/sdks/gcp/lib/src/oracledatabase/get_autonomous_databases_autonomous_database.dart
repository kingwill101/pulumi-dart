// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_autonomous_databases_autonomous_database_property.dart';
import 'get_autonomous_databases_autonomous_database_source_config.dart';

class const GetAutonomousDatabasesAutonomousDatabase({
  /// The password for the default ADMIN user.
  required final pulumi.Input<String> adminPassword,

  /// The ID of the Autonomous Database to create. This value is restricted
  /// to (^a-z?$) and must be a maximum of 63
  /// characters in length. The value must start with a letter and end with
  /// a letter or a number.
  required final pulumi.Input<String> autonomousDatabaseId,

  /// The subnet CIDR range for the Autonmous Database.
  required final pulumi.Input<String> cidr,

  /// The date and time that the Autonomous Database was created.
  required final pulumi.Input<String> createTime,

  /// The name of the Autonomous Database. The database name must be unique in
  /// the project. The name must begin with a letter and can
  /// contain a maximum of 30 alphanumeric characters.
  required final pulumi.Input<String> database,

  /// Whether Terraform will be prevented from destroying the instance. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'terraform apply' would delete the instance,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  required final pulumi.Input<String> deletionPolicy,

  /// Whether or not to allow Terraform to destroy the instance. Unless this field is set to false in Terraform state, a terraform destroy or terraform apply that would delete the instance will fail.
  required final pulumi.Input<bool> deletionProtection,

  /// List of supported GCP region to clone the Autonomous Database for disaster recovery.
  required final pulumi.Input<List<String>> disasterRecoverySupportedLocations,

  /// The display name for the Autonomous Database. The name does not have to
  /// be unique within your project.
  required final pulumi.Input<String> displayName,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Terraform, other clients and services.
  required final pulumi.Input<Map<String, String>> effectiveLabels,

  /// The ID of the subscription entitlement associated with the Autonomous
  /// Database.
  required final pulumi.Input<String> entitlementId,

  /// The labels or tags associated with the Autonomous Database.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field 'effective_labels' for all of the labels present on the resource.
  required final pulumi.Input<Map<String, String>> labels,

  /// The location of the resource.
  ///
  /// - - -
  required final pulumi.Input<String> location,

  /// Identifier. The name of the Autonomous Database resource in the following format:
  /// projects/{project}/locations/{region}/autonomousDatabases/{autonomous_database}
  required final pulumi.Input<String> name,

  /// The name of the VPC network used by the Autonomous Database.
  /// Format: projects/{project}/global/networks/{network}
  required final pulumi.Input<String> network,

  /// The name of the OdbNetwork associated with the Autonomous Database.
  /// Format:
  /// projects/{project}/locations/{location}/odbNetworks/{odb_network}
  /// It is optional but if specified, this should match the parent ODBNetwork of
  /// the odbSubnet and backup_odb_subnet.
  required final pulumi.Input<String> odbNetwork,

  /// The name of the OdbSubnet associated with the Autonomous Database for
  /// IP allocation. Format:
  /// projects/{project}/locations/{location}/odbNetworks/{odb_network}/odbSubnets/{odb_subnet}
  required final pulumi.Input<String> odbSubnet,

  /// The peer Autonomous Database names of the given Autonomous Database.
  required final pulumi.Input<List<String>> peerAutonomousDatabases,

  /// The project to which the resource belongs. If it
  /// is not provided, the provider project is used.
  required final pulumi.Input<String> project,

  /// The properties of an Autonomous Database.
  required final pulumi.Input<
    List<GetAutonomousDatabasesAutonomousDatabaseProperty>
  >
  properties,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  required final pulumi.Input<Map<String, String>> pulumiLabels,

  /// The source Autonomous Database configuration for the standby Autonomous Database.
  required final pulumi.Input<
    List<GetAutonomousDatabasesAutonomousDatabaseSourceConfig>
  >
  sourceConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminPassword': adminPassword,
      'autonomousDatabaseId': autonomousDatabaseId,
      'cidr': cidr,
      'createTime': createTime,
      'database': database,
      'deletionPolicy': deletionPolicy,
      'deletionProtection': deletionProtection,
      'disasterRecoverySupportedLocations': disasterRecoverySupportedLocations,
      'displayName': displayName,
      'effectiveLabels': effectiveLabels,
      'entitlementId': entitlementId,
      'labels': labels,
      'location': location,
      'name': name,
      'network': network,
      'odbNetwork': odbNetwork,
      'odbSubnet': odbSubnet,
      'peerAutonomousDatabases': peerAutonomousDatabases,
      'project': project,
      'properties':
          pulumi.Input.mapInputValue<
            List<GetAutonomousDatabasesAutonomousDatabaseProperty>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  GetAutonomousDatabasesAutonomousDatabaseProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pulumiLabels': pulumiLabels,
      'sourceConfigs':
          pulumi.Input.mapInputValue<
            List<GetAutonomousDatabasesAutonomousDatabaseSourceConfig>,
            List<Map<String, dynamic>>
          >(
            sourceConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetAutonomousDatabasesAutonomousDatabaseSourceConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminPassword: pulumi.decodeInput(
        map['adminPassword'],
        pulumi.decodeString,
      ),
      autonomousDatabaseId: pulumi.decodeInput(
        map['autonomousDatabaseId'],
        pulumi.decodeString,
      ),
      cidr: pulumi.decodeInput(map['cidr'], pulumi.decodeString),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      disasterRecoverySupportedLocations: pulumi.decodeInput(
        map['disasterRecoverySupportedLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      effectiveLabels: pulumi.decodeInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      entitlementId: pulumi.decodeInput(
        map['entitlementId'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      odbNetwork: pulumi.decodeInput(map['odbNetwork'], pulumi.decodeString),
      odbSubnet: pulumi.decodeInput(map['odbSubnet'], pulumi.decodeString),
      peerAutonomousDatabases: pulumi.decodeInput(
        map['peerAutonomousDatabases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabasesAutonomousDatabaseProperty.fromMap,
        ),
      ),
      pulumiLabels: pulumi.decodeInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      sourceConfigs: pulumi.decodeInput(
        map['sourceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabasesAutonomousDatabaseSourceConfig.fromMap,
        ),
      ),
    );
  }
}
