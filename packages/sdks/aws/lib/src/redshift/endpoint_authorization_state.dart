// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering EndpointAuthorization resources.
class const EndpointAuthorizationState({
  /// The Amazon Web Services account ID to grant access to.
  final pulumi.Input<String?>? account,

  /// Indicates whether all VPCs in the grantee account are allowed access to the cluster.
  final pulumi.Input<bool?>? allowedAllVpcs,

  /// The cluster identifier of the cluster to grant access to.
  final pulumi.Input<String?>? clusterIdentifier,

  /// The number of Redshift-managed VPC endpoints created for the authorization.
  final pulumi.Input<int?>? endpointCount,

  /// Indicates whether to force the revoke action. If true, the Redshift-managed VPC endpoints associated with the endpoint authorization are also deleted. Default value is `false`.
  final pulumi.Input<bool?>? forceDelete,

  /// The Amazon Web Services account ID of the grantee of the cluster.
  final pulumi.Input<String?>? grantee,

  /// The Amazon Web Services account ID of the cluster owner.
  final pulumi.Input<String?>? grantor,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// VPC identifiers to grant access to. If none are specified all VPCs in shared account are allowed.
  final pulumi.Input<List<String>?>? vpcIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'account': ?account,
      'allowedAllVpcs': ?allowedAllVpcs,
      'clusterIdentifier': ?clusterIdentifier,
      'endpointCount': ?endpointCount,
      'forceDelete': ?forceDelete,
      'grantee': ?grantee,
      'grantor': ?grantor,
      'region': ?region,
      'vpcIds': ?vpcIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      account: pulumi.decodeOptionalInput(map['account'], pulumi.decodeString),
      allowedAllVpcs: pulumi.decodeOptionalInput(
        map['allowedAllVpcs'],
        pulumi.decodeBool,
      ),
      clusterIdentifier: pulumi.decodeOptionalInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      endpointCount: pulumi.decodeOptionalInput(
        map['endpointCount'],
        pulumi.decodeInt,
      ),
      forceDelete: pulumi.decodeOptionalInput(
        map['forceDelete'],
        pulumi.decodeBool,
      ),
      grantee: pulumi.decodeOptionalInput(map['grantee'], pulumi.decodeString),
      grantor: pulumi.decodeOptionalInput(map['grantor'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpcIds: pulumi.decodeOptionalInput(
        map['vpcIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
