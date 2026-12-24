// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_definition.dart';
import 'compute_isolation_properties.dart';
import 'compute_profile.dart';
import 'disk_encryption_properties.dart';
import 'encryption_in_transit_properties.dart';
import 'kafka_rest_properties.dart';
import 'network_properties.dart';
import 'private_link_configuration.dart';
import 'security_profile.dart';
import 'storage_profile.dart';

/// The cluster create parameters.
class ClusterCreateProperties {
  /// The cluster definition.
  final pulumi.Input<ClusterDefinition?>? clusterDefinition;

  /// The version of the cluster.
  final pulumi.Input<String?>? clusterVersion;

  /// The compute isolation properties.
  final pulumi.Input<ComputeIsolationProperties?>? computeIsolationProperties;

  /// The compute profile.
  final pulumi.Input<ComputeProfile?>? computeProfile;

  /// The disk encryption properties.
  final pulumi.Input<DiskEncryptionProperties?>? diskEncryptionProperties;

  /// The encryption-in-transit properties.
  final pulumi.Input<EncryptionInTransitProperties?>?
  encryptionInTransitProperties;

  /// The cluster kafka rest proxy configuration.
  final pulumi.Input<KafkaRestProperties?>? kafkaRestProperties;

  /// The minimal supported tls version.
  final pulumi.Input<String?>? minSupportedTlsVersion;

  /// The network properties.
  final pulumi.Input<NetworkProperties?>? networkProperties;

  /// The type of operating system.
  final pulumi.Input<dynamic>? osType;

  /// The private link configurations.
  final pulumi.Input<List<PrivateLinkConfiguration>?>?
  privateLinkConfigurations;

  /// The security profile.
  final pulumi.Input<SecurityProfile?>? securityProfile;

  /// The storage profile.
  final pulumi.Input<StorageProfile?>? storageProfile;

  /// The cluster tier.
  final pulumi.Input<dynamic>? tier;

  /// Creates a new [ClusterCreateProperties].
  /// [clusterDefinition] The cluster definition.
  /// [clusterVersion] The version of the cluster.
  /// [computeIsolationProperties] The compute isolation properties.
  /// [computeProfile] The compute profile.
  /// [diskEncryptionProperties] The disk encryption properties.
  /// [encryptionInTransitProperties] The encryption-in-transit properties.
  /// [kafkaRestProperties] The cluster kafka rest proxy configuration.
  /// [minSupportedTlsVersion] The minimal supported tls version.
  /// [networkProperties] The network properties.
  /// [osType] The type of operating system.
  /// [privateLinkConfigurations] The private link configurations.
  /// [securityProfile] The security profile.
  /// [storageProfile] The storage profile.
  /// [tier] The cluster tier.
  new({
    this.clusterDefinition,
    this.clusterVersion,
    this.computeIsolationProperties,
    this.computeProfile,
    this.diskEncryptionProperties,
    this.encryptionInTransitProperties,
    this.kafkaRestProperties,
    this.minSupportedTlsVersion,
    this.networkProperties,
    this.osType,
    this.privateLinkConfigurations,
    this.securityProfile,
    this.storageProfile,
    pulumi.Input<dynamic>? tier,
  }) : tier = tier ?? pulumi.Input.fromValue('Standard');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterDefinition,
            Map<String, dynamic>
          >(clusterDefinition, (value) => value.toMap()),
      'clusterVersion': ?clusterVersion,
      'computeIsolationProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeIsolationProperties,
            Map<String, dynamic>
          >(computeIsolationProperties, (value) => value.toMap()),
      'computeProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeProfile,
            Map<String, dynamic>
          >(computeProfile, (value) => value.toMap()),
      'diskEncryptionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DiskEncryptionProperties,
            Map<String, dynamic>
          >(diskEncryptionProperties, (value) => value.toMap()),
      'encryptionInTransitProperties':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionInTransitProperties,
            Map<String, dynamic>
          >(encryptionInTransitProperties, (value) => value.toMap()),
      'kafkaRestProperties':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaRestProperties,
            Map<String, dynamic>
          >(kafkaRestProperties, (value) => value.toMap()),
      'minSupportedTlsVersion': ?minSupportedTlsVersion,
      'networkProperties':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkProperties,
            Map<String, dynamic>
          >(networkProperties, (value) => value.toMap()),
      'osType': ?osType,
      'privateLinkConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateLinkConfiguration>,
            List<Map<String, dynamic>>
          >(
            privateLinkConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateLinkConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityProfile,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            StorageProfile,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterDefinition: pulumi.decodeOptionalObjectInput(
        map['clusterDefinition'],
        ClusterDefinition.fromMap,
      ),
      clusterVersion: pulumi.decodeOptionalInput(
        map['clusterVersion'],
        pulumi.decodeString,
      ),
      computeIsolationProperties: pulumi.decodeOptionalObjectInput(
        map['computeIsolationProperties'],
        ComputeIsolationProperties.fromMap,
      ),
      computeProfile: pulumi.decodeOptionalObjectInput(
        map['computeProfile'],
        ComputeProfile.fromMap,
      ),
      diskEncryptionProperties: pulumi.decodeOptionalObjectInput(
        map['diskEncryptionProperties'],
        DiskEncryptionProperties.fromMap,
      ),
      encryptionInTransitProperties: pulumi.decodeOptionalObjectInput(
        map['encryptionInTransitProperties'],
        EncryptionInTransitProperties.fromMap,
      ),
      kafkaRestProperties: pulumi.decodeOptionalObjectInput(
        map['kafkaRestProperties'],
        KafkaRestProperties.fromMap,
      ),
      minSupportedTlsVersion: pulumi.decodeOptionalInput(
        map['minSupportedTlsVersion'],
        pulumi.decodeString,
      ),
      networkProperties: pulumi.decodeOptionalObjectInput(
        map['networkProperties'],
        NetworkProperties.fromMap,
      ),
      osType: pulumi.decodeOptionalInput(map['osType'], (value) => value),
      privateLinkConfigurations: pulumi.decodeOptionalInput(
        map['privateLinkConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, PrivateLinkConfiguration.fromMap),
      ),
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        SecurityProfile.fromMap,
      ),
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        StorageProfile.fromMap,
      ),
      tier: pulumi.decodeOptionalInput(map['tier'], (value) => value),
    );
  }
}
