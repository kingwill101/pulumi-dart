// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authentication_method_ldap_properties.dart';
import 'cassandra_error.dart';

/// Properties of a managed Cassandra data center.
class const DataCenterResourceProperties({
  /// Ldap authentication method properties. This feature is in preview.
  final pulumi.Input<AuthenticationMethodLdapProperties?>?
  authenticationMethodLdapProperties,

  /// If the data center has Availability Zone support, apply it to the Virtual Machine ScaleSet that host the cassandra data center virtual machines.
  final pulumi.Input<bool?>? availabilityZone,

  /// Indicates the Key Uri of the customer key to use for encryption of the backup storage account.
  final pulumi.Input<String?>? backupStorageCustomerKeyUri,

  /// A fragment of a cassandra.yaml configuration file to be included in the cassandra.yaml for all nodes in this data center. The fragment should be Base64 encoded, and only a subset of keys are allowed.
  final pulumi.Input<String?>? base64EncodedCassandraYamlFragment,

  /// The region this data center should be created in.
  final pulumi.Input<String?>? dataCenterLocation,

  /// Whether the data center has been deallocated.
  final pulumi.Input<bool?>? deallocated,

  /// Resource id of a subnet the nodes in this data center should have their network interfaces connected to. The subnet must be in the same region specified in 'dataCenterLocation' and must be able to route to the subnet specified in the cluster's 'delegatedManagementSubnetId' property. This resource id will be of the form '/subscriptions/&lt;subscription id&gt;/resourceGroups/&lt;resource group&gt;/providers/Microsoft.Network/virtualNetworks/&lt;virtual network&gt;/subnets/&lt;subnet&gt;'.
  final pulumi.Input<String?>? delegatedSubnetId,

  /// Number of disks attached to each node. Default is 4.
  final pulumi.Input<int?>? diskCapacity,

  /// Disk SKU used for data centers. Default value is P30.
  final pulumi.Input<String?>? diskSku,

  /// Key uri to use for encryption of managed disks. Ensure the system assigned identity of the cluster has been assigned appropriate permissions(key get/wrap/unwrap permissions) on the key.
  final pulumi.Input<String?>? managedDiskCustomerKeyUri,

  /// The number of nodes the data center should have. This is the desired number. After it is set, it may take some time for the data center to be scaled to match. To monitor the number of nodes and their status, use the fetchNodeStatus method on the cluster.
  final pulumi.Input<int?>? nodeCount,

  /// Ip of the VPN Endpoint for this data center.
  final pulumi.Input<String?>? privateEndpointIpAddress,

  /// Error related to resource provisioning.
  final pulumi.Input<CassandraError?>? provisionError,

  /// The status of the resource at the time the operation was called.
  final pulumi.Input<dynamic>? provisioningState,

  /// Virtual Machine SKU used for data centers. Default value is Standard_DS14_v2
  final pulumi.Input<String?>? sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMethodLdapProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AuthenticationMethodLdapProperties,
            Map<String, dynamic>
          >(authenticationMethodLdapProperties, (value) => value.toMap()),
      'availabilityZone': ?availabilityZone,
      'backupStorageCustomerKeyUri': ?backupStorageCustomerKeyUri,
      'base64EncodedCassandraYamlFragment': ?base64EncodedCassandraYamlFragment,
      'dataCenterLocation': ?dataCenterLocation,
      'deallocated': ?deallocated,
      'delegatedSubnetId': ?delegatedSubnetId,
      'diskCapacity': ?diskCapacity,
      'diskSku': ?diskSku,
      'managedDiskCustomerKeyUri': ?managedDiskCustomerKeyUri,
      'nodeCount': ?nodeCount,
      'privateEndpointIpAddress': ?privateEndpointIpAddress,
      'provisionError':
          ?pulumi.Input.mapOptionalInputValue<
            CassandraError,
            Map<String, dynamic>
          >(provisionError, (value) => value.toMap()),
      'provisioningState': ?provisioningState,
      'sku': ?sku,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMethodLdapProperties: pulumi.decodeOptionalObjectInput(
        map['authenticationMethodLdapProperties'],
        AuthenticationMethodLdapProperties.fromMap,
      ),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeBool,
      ),
      backupStorageCustomerKeyUri: pulumi.decodeOptionalInput(
        map['backupStorageCustomerKeyUri'],
        pulumi.decodeString,
      ),
      base64EncodedCassandraYamlFragment: pulumi.decodeOptionalInput(
        map['base64EncodedCassandraYamlFragment'],
        pulumi.decodeString,
      ),
      dataCenterLocation: pulumi.decodeOptionalInput(
        map['dataCenterLocation'],
        pulumi.decodeString,
      ),
      deallocated: pulumi.decodeOptionalInput(
        map['deallocated'],
        pulumi.decodeBool,
      ),
      delegatedSubnetId: pulumi.decodeOptionalInput(
        map['delegatedSubnetId'],
        pulumi.decodeString,
      ),
      diskCapacity: pulumi.decodeOptionalInput(
        map['diskCapacity'],
        pulumi.decodeInt,
      ),
      diskSku: pulumi.decodeOptionalInput(map['diskSku'], pulumi.decodeString),
      managedDiskCustomerKeyUri: pulumi.decodeOptionalInput(
        map['managedDiskCustomerKeyUri'],
        pulumi.decodeString,
      ),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      privateEndpointIpAddress: pulumi.decodeOptionalInput(
        map['privateEndpointIpAddress'],
        pulumi.decodeString,
      ),
      provisionError: pulumi.decodeOptionalObjectInput(
        map['provisionError'],
        CassandraError.fromMap,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
    );
  }
}
