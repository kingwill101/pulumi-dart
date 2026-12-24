// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_connection_psc_interface_config.dart';
import 'private_connection_reserved_public_ip_config.dart';
import 'private_connection_vpc_peering_config.dart';

/// {@template pulumi_databasemigrationservice_private_connection_private_connection_args_doc}
/// The set of arguments for PrivateConnection.
/// {@endtemplate}
/// {@macro pulumi_databasemigrationservice_private_connection_private_connection_args_doc}
class const PrivateConnectionArgs({
  /// If set to true, will skip validations.
  final pulumi.Input<bool?>? createWithoutValidation,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Display name.
  final pulumi.Input<String?>? displayName,

  /// Labels.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The name of the location this private connection is located in.
  required final pulumi.Input<String> location,

  /// The private connectivity identifier.
  required final pulumi.Input<String> privateConnectionId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The PSC Interface configuration is used to create PSC Interface
  /// between DMS's internal VPC and the consumer's PSC.
  /// Structure is documented below.
  final pulumi.Input<PrivateConnectionPscInterfaceConfig?>? pscInterfaceConfig,

  /// The Reserved Public IP configuration.
  /// Structure is documented below.
  final pulumi.Input<PrivateConnectionReservedPublicIpConfig?>?
  reservedPublicIpConfig,

  /// The VPC Peering configuration is used to create VPC peering
  /// between databasemigrationservice and the consumer's VPC.
  /// Structure is documented below.
  final pulumi.Input<PrivateConnectionVpcPeeringConfig?>? vpcPeeringConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createWithoutValidation': ?createWithoutValidation,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'labels': ?labels,
      'location': location,
      'privateConnectionId': privateConnectionId,
      'project': ?project,
      'pscInterfaceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateConnectionPscInterfaceConfig,
            Map<String, dynamic>
          >(pscInterfaceConfig, (value) => value.toMap()),
      'reservedPublicIpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateConnectionReservedPublicIpConfig,
            Map<String, dynamic>
          >(reservedPublicIpConfig, (value) => value.toMap()),
      'vpcPeeringConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateConnectionVpcPeeringConfig,
            Map<String, dynamic>
          >(vpcPeeringConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createWithoutValidation: pulumi.decodeOptionalInput(
        map['createWithoutValidation'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      privateConnectionId: pulumi.decodeInput(
        map['privateConnectionId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pscInterfaceConfig: pulumi.decodeOptionalObjectInput(
        map['pscInterfaceConfig'],
        PrivateConnectionPscInterfaceConfig.fromMap,
      ),
      reservedPublicIpConfig: pulumi.decodeOptionalObjectInput(
        map['reservedPublicIpConfig'],
        PrivateConnectionReservedPublicIpConfig.fromMap,
      ),
      vpcPeeringConfig: pulumi.decodeOptionalObjectInput(
        map['vpcPeeringConfig'],
        PrivateConnectionVpcPeeringConfig.fromMap,
      ),
    );
  }
}
