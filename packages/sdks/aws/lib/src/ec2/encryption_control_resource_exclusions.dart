// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_control_resource_exclusions_egress_only_internet_gateway.dart';
import 'encryption_control_resource_exclusions_elastic_file_system.dart';
import 'encryption_control_resource_exclusions_internet_gateway.dart';
import 'encryption_control_resource_exclusions_lambda.dart';
import 'encryption_control_resource_exclusions_nat_gateway.dart';
import 'encryption_control_resource_exclusions_virtual_private_gateway.dart';
import 'encryption_control_resource_exclusions_vpc_lattice.dart';
import 'encryption_control_resource_exclusions_vpc_peering.dart';

class const EncryptionControlResourceExclusions({
  /// Encryption enforcement state for Egress-Only Internet Gateways. See `resource_exclusions.egress_only_internet_gateway` below.
  required final pulumi.Input<
    EncryptionControlResourceExclusionsEgressOnlyInternetGateway
  >
  egressOnlyInternetGateway,

  /// Encryption enforcement state for Elastic File System (EFS). See `resource_exclusions.elastic_file_system` below.
  required final pulumi.Input<
    EncryptionControlResourceExclusionsElasticFileSystem
  >
  elasticFileSystem,

  /// Encryption enforcement state for Internet Gateways. See `resource_exclusions.internet_gateway` below.
  required final pulumi.Input<
    EncryptionControlResourceExclusionsInternetGateway
  >
  internetGateway,

  /// Encryption enforcement state for Lambda Functions. See `resource_exclusions.lambda` below.
  required final pulumi.Input<EncryptionControlResourceExclusionsLambda> lambda,

  /// Encryption enforcement state for NAT Gateways. See `resource_exclusions.nat_gateway` below.
  required final pulumi.Input<EncryptionControlResourceExclusionsNatGateway>
  natGateway,

  /// Encryption enforcement state for Virtual Private Gateways. See `resource_exclusions.virtual_private_gateway` below.
  required final pulumi.Input<
    EncryptionControlResourceExclusionsVirtualPrivateGateway
  >
  virtualPrivateGateway,

  /// Encryption enforcement state for VPC Lattice. See `resource_exclusions.vpc_lattice` below.
  required final pulumi.Input<EncryptionControlResourceExclusionsVpcLattice>
  vpcLattice,

  /// Encryption enforcement state for peered VPCs. See `resource_exclusions.vpc_peering` below.
  required final pulumi.Input<EncryptionControlResourceExclusionsVpcPeering>
  vpcPeering,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressOnlyInternetGateway':
          pulumi.Input.mapInputValue<
            EncryptionControlResourceExclusionsEgressOnlyInternetGateway,
            Map<String, dynamic>
          >(egressOnlyInternetGateway, (value) => value.toMap()),
      'elasticFileSystem':
          pulumi.Input.mapInputValue<
            EncryptionControlResourceExclusionsElasticFileSystem,
            Map<String, dynamic>
          >(elasticFileSystem, (value) => value.toMap()),
      'internetGateway':
          pulumi.Input.mapInputValue<
            EncryptionControlResourceExclusionsInternetGateway,
            Map<String, dynamic>
          >(internetGateway, (value) => value.toMap()),
      'lambda':
          pulumi.Input.mapInputValue<
            EncryptionControlResourceExclusionsLambda,
            Map<String, dynamic>
          >(lambda, (value) => value.toMap()),
      'natGateway':
          pulumi.Input.mapInputValue<
            EncryptionControlResourceExclusionsNatGateway,
            Map<String, dynamic>
          >(natGateway, (value) => value.toMap()),
      'virtualPrivateGateway':
          pulumi.Input.mapInputValue<
            EncryptionControlResourceExclusionsVirtualPrivateGateway,
            Map<String, dynamic>
          >(virtualPrivateGateway, (value) => value.toMap()),
      'vpcLattice':
          pulumi.Input.mapInputValue<
            EncryptionControlResourceExclusionsVpcLattice,
            Map<String, dynamic>
          >(vpcLattice, (value) => value.toMap()),
      'vpcPeering':
          pulumi.Input.mapInputValue<
            EncryptionControlResourceExclusionsVpcPeering,
            Map<String, dynamic>
          >(vpcPeering, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressOnlyInternetGateway: pulumi.decodeObjectInput(
        map['egressOnlyInternetGateway'],
        EncryptionControlResourceExclusionsEgressOnlyInternetGateway.fromMap,
      ),
      elasticFileSystem: pulumi.decodeObjectInput(
        map['elasticFileSystem'],
        EncryptionControlResourceExclusionsElasticFileSystem.fromMap,
      ),
      internetGateway: pulumi.decodeObjectInput(
        map['internetGateway'],
        EncryptionControlResourceExclusionsInternetGateway.fromMap,
      ),
      lambda: pulumi.decodeObjectInput(
        map['lambda'],
        EncryptionControlResourceExclusionsLambda.fromMap,
      ),
      natGateway: pulumi.decodeObjectInput(
        map['natGateway'],
        EncryptionControlResourceExclusionsNatGateway.fromMap,
      ),
      virtualPrivateGateway: pulumi.decodeObjectInput(
        map['virtualPrivateGateway'],
        EncryptionControlResourceExclusionsVirtualPrivateGateway.fromMap,
      ),
      vpcLattice: pulumi.decodeObjectInput(
        map['vpcLattice'],
        EncryptionControlResourceExclusionsVpcLattice.fromMap,
      ),
      vpcPeering: pulumi.decodeObjectInput(
        map['vpcPeering'],
        EncryptionControlResourceExclusionsVpcPeering.fromMap,
      ),
    );
  }
}
