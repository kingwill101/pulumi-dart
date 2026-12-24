// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshift_endpoint_authorization_endpoint_authorization_args_doc}
/// The set of arguments for EndpointAuthorization.
/// {@endtemplate}
/// {@macro pulumi_redshift_endpoint_authorization_endpoint_authorization_args_doc}
class const EndpointAuthorizationArgs({
  /// The Amazon Web Services account ID to grant access to.
  required final pulumi.Input<String> account,

  /// The cluster identifier of the cluster to grant access to.
  required final pulumi.Input<String> clusterIdentifier,

  /// Indicates whether to force the revoke action. If true, the Redshift-managed VPC endpoints associated with the endpoint authorization are also deleted. Default value is `false`.
  final pulumi.Input<bool?>? forceDelete,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// VPC identifiers to grant access to. If none are specified all VPCs in shared account are allowed.
  final pulumi.Input<List<String>?>? vpcIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'account': account,
      'clusterIdentifier': clusterIdentifier,
      'forceDelete': ?forceDelete,
      'region': ?region,
      'vpcIds': ?vpcIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      account: pulumi.decodeInput(map['account'], pulumi.decodeString),
      clusterIdentifier: pulumi.decodeInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      forceDelete: pulumi.decodeOptionalInput(
        map['forceDelete'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpcIds: pulumi.decodeOptionalInput(
        map['vpcIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
