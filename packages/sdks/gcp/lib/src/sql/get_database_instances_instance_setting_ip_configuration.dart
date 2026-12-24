// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_database_instances_instance_setting_ip_configuration_authorized_network.dart';
import 'get_database_instances_instance_setting_ip_configuration_psc_config.dart';

class const GetDatabaseInstancesInstanceSettingIpConfiguration({
  /// The name of the allocated ip range for the private ip CloudSQL instance. For example: "google-managed-services-default". If set, the instance ip will be created in the allocated range. The range name must comply with RFC 1035. Specifically, the name must be 1-63 characters long and match the regular expression a-z?.
  required final pulumi.Input<String> allocatedIpRange,
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingIpConfigurationAuthorizedNetwork>
  >
  authorizedNetworks,

  /// The custom subject alternative names for an instance with "CUSTOMER_MANAGED_CAS_CA" as the "serverCaMode".
  required final pulumi.Input<List<String>> customSubjectAlternativeNames,

  /// Whether Google Cloud services such as BigQuery are allowed to access data in this Cloud SQL instance over a private IP connection. SQLSERVER database type is not supported.
  required final pulumi.Input<bool> enablePrivatePathForGoogleCloudServices,

  /// Whether this Cloud SQL instance should be assigned a public IPV4 address. At least ipv4Enabled must be enabled or a privateNetwork must be configured.
  required final pulumi.Input<bool> ipv4Enabled,

  /// The VPC network from which the Cloud SQL instance is accessible for private IP. For example, projects/myProject/global/networks/default. Specifying a network enables private IP. At least ipv4Enabled must be enabled or a privateNetwork must be configured. This setting can be updated, but it cannot be removed after it is set.
  required final pulumi.Input<String> privateNetwork,

  /// PSC settings for a Cloud SQL instance.
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingIpConfigurationPscConfig>
  >
  pscConfigs,

  /// Specify how the server certificate's Certificate Authority is hosted.
  required final pulumi.Input<String> serverCaMode,

  /// The resource name of the server CA pool for an instance with "CUSTOMER_MANAGED_CAS_CA" as the "serverCaMode".
  required final pulumi.Input<String> serverCaPool,

  /// Settings for how the server certificate gets rotated.
  required final pulumi.Input<String> serverCertificateRotationMode,

  /// Specify how SSL connection should be enforced in DB connections.
  required final pulumi.Input<String> sslMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedIpRange': allocatedIpRange,
      'authorizedNetworks':
          pulumi.Input.mapInputValue<
            List<
              GetDatabaseInstancesInstanceSettingIpConfigurationAuthorizedNetwork
            >,
            List<Map<String, dynamic>>
          >(
            authorizedNetworks,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingIpConfigurationAuthorizedNetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customSubjectAlternativeNames': customSubjectAlternativeNames,
      'enablePrivatePathForGoogleCloudServices':
          enablePrivatePathForGoogleCloudServices,
      'ipv4Enabled': ipv4Enabled,
      'privateNetwork': privateNetwork,
      'pscConfigs':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceSettingIpConfigurationPscConfig>,
            List<Map<String, dynamic>>
          >(
            pscConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingIpConfigurationPscConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serverCaMode': serverCaMode,
      'serverCaPool': serverCaPool,
      'serverCertificateRotationMode': serverCertificateRotationMode,
      'sslMode': sslMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedIpRange: pulumi.decodeInput(
        map['allocatedIpRange'],
        pulumi.decodeString,
      ),
      authorizedNetworks: pulumi.decodeInput(
        map['authorizedNetworks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingIpConfigurationAuthorizedNetwork
              .fromMap,
        ),
      ),
      customSubjectAlternativeNames: pulumi.decodeInput(
        map['customSubjectAlternativeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enablePrivatePathForGoogleCloudServices: pulumi.decodeInput(
        map['enablePrivatePathForGoogleCloudServices'],
        pulumi.decodeBool,
      ),
      ipv4Enabled: pulumi.decodeInput(map['ipv4Enabled'], pulumi.decodeBool),
      privateNetwork: pulumi.decodeInput(
        map['privateNetwork'],
        pulumi.decodeString,
      ),
      pscConfigs: pulumi.decodeInput(
        map['pscConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingIpConfigurationPscConfig.fromMap,
        ),
      ),
      serverCaMode: pulumi.decodeInput(
        map['serverCaMode'],
        pulumi.decodeString,
      ),
      serverCaPool: pulumi.decodeInput(
        map['serverCaPool'],
        pulumi.decodeString,
      ),
      serverCertificateRotationMode: pulumi.decodeInput(
        map['serverCertificateRotationMode'],
        pulumi.decodeString,
      ),
      sslMode: pulumi.decodeInput(map['sslMode'], pulumi.decodeString),
    );
  }
}
