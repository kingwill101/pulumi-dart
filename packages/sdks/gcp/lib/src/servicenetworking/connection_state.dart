// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Connection resources.
class const ConnectionState({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API. The VPC
  /// peering created by the connection is left in place, which will block deletion
  /// of the network.
  /// When set to "REMOVE_PEERING", the connection is deleted, and if the API
  /// refuses because service producer resources still use it, the VPC peering is
  /// removed from the network so that the network can be deleted. See
  /// Deleting a connection below.
  /// When set to "DELETE" or any other value, deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Name of VPC network connected with service producers using VPC peering.
  final pulumi.Input<String?>? network,

  /// (Computed) The name of the VPC Network Peering connection that was created by the service producer.
  final pulumi.Input<String?>? peering,

  /// Named IP address range(s) of PEERING type reserved for
  /// this service provider. Note that invoking this method with a different range when connection
  /// is already established will not reallocate already provisioned service producer subnetworks.
  final pulumi.Input<List<String>?>? reservedPeeringRanges,

  /// Provider peering service that is managing peering connectivity for a
  /// service provider organization. For Google services that support this functionality it is
  /// 'servicenetworking.googleapis.com'.
  final pulumi.Input<String?>? service,

  /// When set to true, enforce an update of the reserved peering ranges on the existing service networking connection in case of a new connection creation failure.
  final pulumi.Input<bool?>? updateOnCreationFail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'network': ?network,
      'peering': ?peering,
      'reservedPeeringRanges': ?reservedPeeringRanges,
      'service': ?service,
      'updateOnCreationFail': ?updateOnCreationFail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      peering: pulumi.decodeOptionalInput(map['peering'], pulumi.decodeString),
      reservedPeeringRanges: pulumi.decodeOptionalInput(
        map['reservedPeeringRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
      updateOnCreationFail: pulumi.decodeOptionalInput(
        map['updateOnCreationFail'],
        pulumi.decodeBool,
      ),
    );
  }
}
