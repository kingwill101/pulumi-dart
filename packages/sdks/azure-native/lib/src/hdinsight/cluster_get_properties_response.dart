// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_definition_response.dart';
import 'compute_isolation_properties_response.dart';
import 'compute_profile_response.dart';
import 'connectivity_endpoint_response.dart';
import 'disk_encryption_properties_response.dart';
import 'encryption_in_transit_properties_response.dart';
import 'errors_response.dart';
import 'excluded_services_config_response.dart';
import 'kafka_rest_properties_response.dart';
import 'network_properties_response.dart';
import 'private_endpoint_connection_response.dart';
import 'private_link_configuration_response.dart';
import 'quota_info_response.dart';
import 'security_profile_response.dart';
import 'storage_profile_response.dart';

/// The properties of cluster.
class const ClusterGetPropertiesResponse({
  /// The cluster definition.
  required final pulumi.Input<ClusterDefinitionResponse> clusterDefinition,

  /// The hdp version of the cluster.
  final pulumi.Input<String?>? clusterHdpVersion,

  /// The cluster id.
  final pulumi.Input<String?>? clusterId,

  /// The state of the cluster.
  final pulumi.Input<String?>? clusterState,

  /// The version of the cluster.
  final pulumi.Input<String?>? clusterVersion,

  /// The compute isolation properties.
  final pulumi.Input<ComputeIsolationPropertiesResponse?>?
  computeIsolationProperties,

  /// The compute profile.
  final pulumi.Input<ComputeProfileResponse?>? computeProfile,

  /// The list of connectivity endpoints.
  final pulumi.Input<List<ConnectivityEndpointResponse>?>?
  connectivityEndpoints,

  /// The date on which the cluster was created.
  final pulumi.Input<String?>? createdDate,

  /// The disk encryption properties.
  final pulumi.Input<DiskEncryptionPropertiesResponse?>?
  diskEncryptionProperties,

  /// The encryption-in-transit properties.
  final pulumi.Input<EncryptionInTransitPropertiesResponse?>?
  encryptionInTransitProperties,

  /// The list of errors.
  final pulumi.Input<List<ErrorsResponse>?>? errors,

  /// The excluded services config.
  final pulumi.Input<ExcludedServicesConfigResponse?>? excludedServicesConfig,

  /// The cluster kafka rest proxy configuration.
  final pulumi.Input<KafkaRestPropertiesResponse?>? kafkaRestProperties,

  /// The minimal supported tls version.
  final pulumi.Input<String?>? minSupportedTlsVersion,

  /// The network properties.
  final pulumi.Input<NetworkPropertiesResponse?>? networkProperties,

  /// The type of operating system.
  final pulumi.Input<String?>? osType,

  /// The list of private endpoint connections.
  required final pulumi.Input<List<PrivateEndpointConnectionResponse>>
  privateEndpointConnections,

  /// The private link configurations.
  final pulumi.Input<List<PrivateLinkConfigurationResponse>?>?
  privateLinkConfigurations,

  /// The provisioning state, which only appears in the response.
  final pulumi.Input<String?>? provisioningState,

  /// The quota information.
  final pulumi.Input<QuotaInfoResponse?>? quotaInfo,

  /// The security profile.
  final pulumi.Input<SecurityProfileResponse?>? securityProfile,

  /// The storage profile.
  final pulumi.Input<StorageProfileResponse?>? storageProfile,

  /// The cluster tier.
  final pulumi.Input<String?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterDefinition':
          pulumi.Input.mapInputValue<
            ClusterDefinitionResponse,
            Map<String, dynamic>
          >(clusterDefinition, (value) => value.toMap()),
      'clusterHdpVersion': ?clusterHdpVersion,
      'clusterId': ?clusterId,
      'clusterState': ?clusterState,
      'clusterVersion': ?clusterVersion,
      'computeIsolationProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeIsolationPropertiesResponse,
            Map<String, dynamic>
          >(computeIsolationProperties, (value) => value.toMap()),
      'computeProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeProfileResponse,
            Map<String, dynamic>
          >(computeProfile, (value) => value.toMap()),
      'connectivityEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectivityEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            connectivityEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectivityEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createdDate': ?createdDate,
      'diskEncryptionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DiskEncryptionPropertiesResponse,
            Map<String, dynamic>
          >(diskEncryptionProperties, (value) => value.toMap()),
      'encryptionInTransitProperties':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionInTransitPropertiesResponse,
            Map<String, dynamic>
          >(encryptionInTransitProperties, (value) => value.toMap()),
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ErrorsResponse>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<ErrorsResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'excludedServicesConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ExcludedServicesConfigResponse,
            Map<String, dynamic>
          >(excludedServicesConfig, (value) => value.toMap()),
      'kafkaRestProperties':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaRestPropertiesResponse,
            Map<String, dynamic>
          >(kafkaRestProperties, (value) => value.toMap()),
      'minSupportedTlsVersion': ?minSupportedTlsVersion,
      'networkProperties':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPropertiesResponse,
            Map<String, dynamic>
          >(networkProperties, (value) => value.toMap()),
      'osType': ?osType,
      'privateEndpointConnections':
          pulumi.Input.mapInputValue<
            List<PrivateEndpointConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateLinkConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateLinkConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            privateLinkConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateLinkConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': ?provisioningState,
      'quotaInfo':
          ?pulumi.Input.mapOptionalInputValue<
            QuotaInfoResponse,
            Map<String, dynamic>
          >(quotaInfo, (value) => value.toMap()),
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityProfileResponse,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            StorageProfileResponse,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterDefinition: pulumi.decodeObjectInput(
        map['clusterDefinition'],
        ClusterDefinitionResponse.fromMap,
      ),
      clusterHdpVersion: pulumi.decodeOptionalInput(
        map['clusterHdpVersion'],
        pulumi.decodeString,
      ),
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      clusterState: pulumi.decodeOptionalInput(
        map['clusterState'],
        pulumi.decodeString,
      ),
      clusterVersion: pulumi.decodeOptionalInput(
        map['clusterVersion'],
        pulumi.decodeString,
      ),
      computeIsolationProperties: pulumi.decodeOptionalObjectInput(
        map['computeIsolationProperties'],
        ComputeIsolationPropertiesResponse.fromMap,
      ),
      computeProfile: pulumi.decodeOptionalObjectInput(
        map['computeProfile'],
        ComputeProfileResponse.fromMap,
      ),
      connectivityEndpoints: pulumi.decodeOptionalInput(
        map['connectivityEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectivityEndpointResponse.fromMap,
        ),
      ),
      createdDate: pulumi.decodeOptionalInput(
        map['createdDate'],
        pulumi.decodeString,
      ),
      diskEncryptionProperties: pulumi.decodeOptionalObjectInput(
        map['diskEncryptionProperties'],
        DiskEncryptionPropertiesResponse.fromMap,
      ),
      encryptionInTransitProperties: pulumi.decodeOptionalObjectInput(
        map['encryptionInTransitProperties'],
        EncryptionInTransitPropertiesResponse.fromMap,
      ),
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(value, ErrorsResponse.fromMap),
      ),
      excludedServicesConfig: pulumi.decodeOptionalObjectInput(
        map['excludedServicesConfig'],
        ExcludedServicesConfigResponse.fromMap,
      ),
      kafkaRestProperties: pulumi.decodeOptionalObjectInput(
        map['kafkaRestProperties'],
        KafkaRestPropertiesResponse.fromMap,
      ),
      minSupportedTlsVersion: pulumi.decodeOptionalInput(
        map['minSupportedTlsVersion'],
        pulumi.decodeString,
      ),
      networkProperties: pulumi.decodeOptionalObjectInput(
        map['networkProperties'],
        NetworkPropertiesResponse.fromMap,
      ),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      privateEndpointConnections: pulumi.decodeInput(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      privateLinkConfigurations: pulumi.decodeOptionalInput(
        map['privateLinkConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateLinkConfigurationResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      quotaInfo: pulumi.decodeOptionalObjectInput(
        map['quotaInfo'],
        QuotaInfoResponse.fromMap,
      ),
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        SecurityProfileResponse.fromMap,
      ),
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        StorageProfileResponse.fromMap,
      ),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
