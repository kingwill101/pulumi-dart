// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'supercomputer_identities.dart';

/// Supercomputer properties
class SupercomputerProperties {
  /// Whether or not to use a customer managed key when encrypting data at rest
  final pulumi.Input<dynamic>? customerManagedKeys;

  /// Disk Encryption Set ID to use for Customer Managed Keys encryption. Required if Customer Managed Keys is enabled.
  final pulumi.Input<String?>? diskEncryptionSetId;

  /// Dictionary of identity properties.
  final pulumi.Input<SupercomputerIdentities> identities;

  /// The Log Analytics Cluster to use for debug logs. This is required when Customer Managed Keys are enabled.
  final pulumi.Input<String?>? logAnalyticsClusterId;

  /// System Subnet ID associated with AKS apiserver. Must be delegated to Microsoft.ContainerService/managedClusters.
  /// It should have connectivity to the system subnet and nodepool subnets.
  final pulumi.Input<String?>? managementSubnetId;

  /// Network egress type provisioned for the supercomputer workloads.
  /// Defaults to LoadBalancer if not specified.
  /// If None is specified, the customer is responsible for providing outbound connectivity for Supercomputer functionality.
  final pulumi.Input<dynamic>? outboundType;

  /// System Subnet ID associated with managed NodePool for system resources.
  /// It should have connectivity to the child NodePool subnets.
  final pulumi.Input<String> subnetId;

  /// The SKU to use for the system node pool.
  final pulumi.Input<dynamic>? systemSku;

  /// Creates a new [SupercomputerProperties].
  /// [customerManagedKeys] Whether or not to use a customer managed key when encrypting data at rest
  /// [diskEncryptionSetId] Disk Encryption Set ID to use for Customer Managed Keys encryption. Required if Customer Managed Keys is enabled.
  /// [identities] Dictionary of identity properties.
  /// [logAnalyticsClusterId] The Log Analytics Cluster to use for debug logs. This is required when Customer Managed Keys are enabled.
  /// [managementSubnetId] System Subnet ID associated with AKS apiserver. Must be delegated to Microsoft.ContainerService/managedClusters.
  /// [outboundType] Network egress type provisioned for the supercomputer workloads.
  /// [subnetId] System Subnet ID associated with managed NodePool for system resources.
  /// [systemSku] The SKU to use for the system node pool.
  new({
    this.customerManagedKeys,
    this.diskEncryptionSetId,
    required this.identities,
    this.logAnalyticsClusterId,
    this.managementSubnetId,
    pulumi.Input<dynamic>? outboundType,
    required this.subnetId,
    this.systemSku,
  }) : outboundType = outboundType ?? pulumi.Input.fromValue('LoadBalancer');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedKeys': ?customerManagedKeys,
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'identities':
          pulumi.Input.mapInputValue<
            SupercomputerIdentities,
            Map<String, dynamic>
          >(identities, (value) => value.toMap()),
      'logAnalyticsClusterId': ?logAnalyticsClusterId,
      'managementSubnetId': ?managementSubnetId,
      'outboundType': ?outboundType,
      'subnetId': subnetId,
      'systemSku': ?systemSku,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedKeys: pulumi.decodeOptionalInput(
        map['customerManagedKeys'],
        (value) => value,
      ),
      diskEncryptionSetId: pulumi.decodeOptionalInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      identities: pulumi.decodeObjectInput(
        map['identities'],
        SupercomputerIdentities.fromMap,
      ),
      logAnalyticsClusterId: pulumi.decodeOptionalInput(
        map['logAnalyticsClusterId'],
        pulumi.decodeString,
      ),
      managementSubnetId: pulumi.decodeOptionalInput(
        map['managementSubnetId'],
        pulumi.decodeString,
      ),
      outboundType: pulumi.decodeOptionalInput(
        map['outboundType'],
        (value) => value,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      systemSku: pulumi.decodeOptionalInput(map['systemSku'], (value) => value),
    );
  }
}
