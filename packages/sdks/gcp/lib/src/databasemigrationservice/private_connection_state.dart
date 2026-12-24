// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_connection_error.dart';
import 'private_connection_psc_interface_config.dart';
import 'private_connection_reserved_public_ip_config.dart';
import 'private_connection_vpc_peering_config.dart';

/// Input properties used for looking up and filtering PrivateConnection resources.
class const PrivateConnectionState({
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

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// The PrivateConnection error in case of failure.
  /// Structure is documented below.
  final pulumi.Input<List<PrivateConnectionError>?>? errors,

  /// Labels.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The name of the location this private connection is located in.
  final pulumi.Input<String?>? location,

  /// The resource's name.
  final pulumi.Input<String?>? name,

  /// The private connectivity identifier.
  final pulumi.Input<String?>? privateConnectionId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The PSC Interface configuration is used to create PSC Interface
  /// between DMS's internal VPC and the consumer's PSC.
  /// Structure is documented below.
  final pulumi.Input<PrivateConnectionPscInterfaceConfig?>? pscInterfaceConfig,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// The Reserved Public IP configuration.
  /// Structure is documented below.
  final pulumi.Input<PrivateConnectionReservedPublicIpConfig?>?
  reservedPublicIpConfig,

  /// State of the PrivateConnection.
  final pulumi.Input<String?>? state,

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
      'effectiveLabels': ?effectiveLabels,
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateConnectionError>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateConnectionError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'privateConnectionId': ?privateConnectionId,
      'project': ?project,
      'pscInterfaceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateConnectionPscInterfaceConfig,
            Map<String, dynamic>
          >(pscInterfaceConfig, (value) => value.toMap()),
      'pulumiLabels': ?pulumiLabels,
      'reservedPublicIpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateConnectionReservedPublicIpConfig,
            Map<String, dynamic>
          >(reservedPublicIpConfig, (value) => value.toMap()),
      'state': ?state,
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
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) =>
            pulumi.decodeObjectList(value, PrivateConnectionError.fromMap),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateConnectionId: pulumi.decodeOptionalInput(
        map['privateConnectionId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pscInterfaceConfig: pulumi.decodeOptionalObjectInput(
        map['pscInterfaceConfig'],
        PrivateConnectionPscInterfaceConfig.fromMap,
      ),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      reservedPublicIpConfig: pulumi.decodeOptionalObjectInput(
        map['reservedPublicIpConfig'],
        PrivateConnectionReservedPublicIpConfig.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      vpcPeeringConfig: pulumi.decodeOptionalObjectInput(
        map['vpcPeeringConfig'],
        PrivateConnectionVpcPeeringConfig.fromMap,
      ),
    );
  }
}
