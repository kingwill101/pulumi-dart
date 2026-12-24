// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vpclattice_get_service_network_service_associations_get_service_network_service_associations_args_doc}
/// Arguments for getServiceNetworkServiceAssociations.
/// {@endtemplate}
/// {@macro pulumi_vpclattice_get_service_network_service_associations_get_service_network_service_associations_args_doc}
class const GetServiceNetworkServiceAssociationsArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID or ARN of the VPC Lattice Service for which you want to list the Service Network Service Associations. Use either `serviceIdentifier` or `serviceNetworkIdentifier` but not both.
  final pulumi.Input<String?>? serviceIdentifier,

  /// ID or ARN of the VPC Lattice Service Network for which you want to list the Service Network Service Associations. Use either `serviceNetworkIdentifier` or `serviceIdentifier` but not both.
  final pulumi.Input<String?>? serviceNetworkIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'serviceIdentifier': ?serviceIdentifier,
      'serviceNetworkIdentifier': ?serviceNetworkIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceIdentifier: pulumi.decodeOptionalInput(
        map['serviceIdentifier'],
        pulumi.decodeString,
      ),
      serviceNetworkIdentifier: pulumi.decodeOptionalInput(
        map['serviceNetworkIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
