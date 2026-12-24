// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshift_endpoint_access_endpoint_access_args_doc}
/// The set of arguments for EndpointAccess.
/// {@endtemplate}
/// {@macro pulumi_redshift_endpoint_access_endpoint_access_args_doc}
class const EndpointAccessArgs({
  /// The cluster identifier of the cluster to access.
  required final pulumi.Input<String> clusterIdentifier,

  /// The Redshift-managed VPC endpoint name.
  required final pulumi.Input<String> endpointName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The Amazon Web Services account ID of the owner of the cluster. This is only required if the cluster is in another Amazon Web Services account.
  final pulumi.Input<String?>? resourceOwner,

  /// The subnet group from which Amazon Redshift chooses the subnet to deploy the endpoint.
  required final pulumi.Input<String> subnetGroupName,

  /// The security group that defines the ports, protocols, and sources for inbound traffic that you are authorizing into your endpoint.
  final pulumi.Input<List<String>?>? vpcSecurityGroupIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterIdentifier': clusterIdentifier,
      'endpointName': endpointName,
      'region': ?region,
      'resourceOwner': ?resourceOwner,
      'subnetGroupName': subnetGroupName,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterIdentifier: pulumi.decodeInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      endpointName: pulumi.decodeInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceOwner: pulumi.decodeOptionalInput(
        map['resourceOwner'],
        pulumi.decodeString,
      ),
      subnetGroupName: pulumi.decodeInput(
        map['subnetGroupName'],
        pulumi.decodeString,
      ),
      vpcSecurityGroupIds: pulumi.decodeOptionalInput(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
