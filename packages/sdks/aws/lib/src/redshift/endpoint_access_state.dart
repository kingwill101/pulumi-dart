// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_access_vpc_endpoint.dart';

/// Input properties used for looking up and filtering EndpointAccess resources.
class const EndpointAccessState({
  /// The DNS address of the endpoint.
  final pulumi.Input<String?>? address,

  /// The cluster identifier of the cluster to access.
  final pulumi.Input<String?>? clusterIdentifier,

  /// The Redshift-managed VPC endpoint name.
  final pulumi.Input<String?>? endpointName,

  /// The port number on which the cluster accepts incoming connections.
  final pulumi.Input<int?>? port,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The Amazon Web Services account ID of the owner of the cluster. This is only required if the cluster is in another Amazon Web Services account.
  final pulumi.Input<String?>? resourceOwner,

  /// The subnet group from which Amazon Redshift chooses the subnet to deploy the endpoint.
  final pulumi.Input<String?>? subnetGroupName,

  /// The connection endpoint for connecting to an Amazon Redshift cluster through the proxy. See details below.
  final pulumi.Input<List<EndpointAccessVpcEndpoint>?>? vpcEndpoints,

  /// The security group that defines the ports, protocols, and sources for inbound traffic that you are authorizing into your endpoint.
  final pulumi.Input<List<String>?>? vpcSecurityGroupIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'clusterIdentifier': ?clusterIdentifier,
      'endpointName': ?endpointName,
      'port': ?port,
      'region': ?region,
      'resourceOwner': ?resourceOwner,
      'subnetGroupName': ?subnetGroupName,
      'vpcEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointAccessVpcEndpoint>,
            List<Map<String, dynamic>>
          >(
            vpcEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointAccessVpcEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      clusterIdentifier: pulumi.decodeOptionalInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      endpointName: pulumi.decodeOptionalInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceOwner: pulumi.decodeOptionalInput(
        map['resourceOwner'],
        pulumi.decodeString,
      ),
      subnetGroupName: pulumi.decodeOptionalInput(
        map['subnetGroupName'],
        pulumi.decodeString,
      ),
      vpcEndpoints: pulumi.decodeOptionalInput(
        map['vpcEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, EndpointAccessVpcEndpoint.fromMap),
      ),
      vpcSecurityGroupIds: pulumi.decodeOptionalInput(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
