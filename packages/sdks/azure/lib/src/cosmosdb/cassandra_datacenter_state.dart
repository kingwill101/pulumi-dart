// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CassandraDatacenter resources.
class const CassandraDatacenterState({
  /// Determines whether availability zones are enabled. Defaults to `true`.
  final pulumi.Input<bool?>? availabilityZonesEnabled,

  /// The key URI of the customer key to use for the encryption of the backup Storage Account.
  final pulumi.Input<String?>? backupStorageCustomerKeyUri,

  /// The fragment of the cassandra.yaml configuration file to be included in the cassandra.yaml for all nodes in this Cassandra Datacenter. The fragment should be Base64 encoded and only a subset of keys is allowed.
  final pulumi.Input<String?>? base64EncodedYamlFragment,

  /// The ID of the Cassandra Cluster. Changing this forces a new Cassandra Datacenter to be created.
  final pulumi.Input<String?>? cassandraClusterId,

  /// The ID of the delegated management subnet for this Cassandra Datacenter. Changing this forces a new Cassandra Datacenter to be created.
  final pulumi.Input<String?>? delegatedManagementSubnetId,

  /// Determines the number of p30 disks that are attached to each node.
  final pulumi.Input<int?>? diskCount,

  /// The Disk SKU that is used for this Cassandra Datacenter. Defaults to `P30`.
  final pulumi.Input<String?>? diskSku,

  /// The Azure Region where the Cassandra Datacenter should exist. Changing this forces a new Cassandra Datacenter to be created.
  final pulumi.Input<String?>? location,

  /// The key URI of the customer key to use for the encryption of the Managed Disk.
  final pulumi.Input<String?>? managedDiskCustomerKeyUri,

  /// The name which should be used for this Cassandra Datacenter. Changing this forces a new Cassandra Datacenter to be created.
  final pulumi.Input<String?>? name,

  /// The number of nodes the Cassandra Datacenter should have. The number should be equal or greater than `3`. Defaults to `3`.
  final pulumi.Input<int?>? nodeCount,

  /// A list of IP Address for the seed nodes in this Cassandra Datacenter.
  final pulumi.Input<List<String>?>? seedNodeIpAddresses,

  /// Determines the selected sku. Defaults to `Standard_E16s_v5`.
  ///
  /// &gt; **Note:** In v4.0 of the provider the `skuName` will have a default value of `Standard_E16s_v5`.
  final pulumi.Input<String?>? skuName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZonesEnabled': ?availabilityZonesEnabled,
      'backupStorageCustomerKeyUri': ?backupStorageCustomerKeyUri,
      'base64EncodedYamlFragment': ?base64EncodedYamlFragment,
      'cassandraClusterId': ?cassandraClusterId,
      'delegatedManagementSubnetId': ?delegatedManagementSubnetId,
      'diskCount': ?diskCount,
      'diskSku': ?diskSku,
      'location': ?location,
      'managedDiskCustomerKeyUri': ?managedDiskCustomerKeyUri,
      'name': ?name,
      'nodeCount': ?nodeCount,
      'seedNodeIpAddresses': ?seedNodeIpAddresses,
      'skuName': ?skuName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZonesEnabled: pulumi.decodeOptionalInput(
        map['availabilityZonesEnabled'],
        pulumi.decodeBool,
      ),
      backupStorageCustomerKeyUri: pulumi.decodeOptionalInput(
        map['backupStorageCustomerKeyUri'],
        pulumi.decodeString,
      ),
      base64EncodedYamlFragment: pulumi.decodeOptionalInput(
        map['base64EncodedYamlFragment'],
        pulumi.decodeString,
      ),
      cassandraClusterId: pulumi.decodeOptionalInput(
        map['cassandraClusterId'],
        pulumi.decodeString,
      ),
      delegatedManagementSubnetId: pulumi.decodeOptionalInput(
        map['delegatedManagementSubnetId'],
        pulumi.decodeString,
      ),
      diskCount: pulumi.decodeOptionalInput(map['diskCount'], pulumi.decodeInt),
      diskSku: pulumi.decodeOptionalInput(map['diskSku'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedDiskCustomerKeyUri: pulumi.decodeOptionalInput(
        map['managedDiskCustomerKeyUri'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      seedNodeIpAddresses: pulumi.decodeOptionalInput(
        map['seedNodeIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      skuName: pulumi.decodeOptionalInput(map['skuName'], pulumi.decodeString),
    );
  }
}
