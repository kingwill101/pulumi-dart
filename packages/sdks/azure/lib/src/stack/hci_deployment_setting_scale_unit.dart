// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hci_deployment_setting_scale_unit_cluster.dart';
import 'hci_deployment_setting_scale_unit_host_network.dart';
import 'hci_deployment_setting_scale_unit_infrastructure_network.dart';
import 'hci_deployment_setting_scale_unit_optional_service.dart';
import 'hci_deployment_setting_scale_unit_physical_node.dart';
import 'hci_deployment_setting_scale_unit_storage.dart';

class const HciDeploymentSettingScaleUnit({
  /// Specify the full name of the Active Directory Organizational Unit container object prepared for the deployment, including the domain components. For example:`OU=HCI01,DC=contoso,DC=com`. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> activeDirectoryOrganizationalUnitPath,

  /// Whether to enable BitLocker for boot volume. Possible values are `true` and `false`. When set to `true`, BitLocker XTS_AES 256-bit encryption is enabled for all data-at-rest on the OS volume of your Azure Stack HCI cluster. This setting is TPM-hardware dependent. Defaults to `true`. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<bool?>? bitlockerBootVolumeEnabled,

  /// Whether to enable BitLocker for data volume. Possible values are `true` and `false`. When set to `true`, BitLocker XTS-AES 256-bit encryption is enabled for all data-at-rest on your Azure Stack HCI cluster shared volumes. Defaults to `true`. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<bool?>? bitlockerDataVolumeEnabled,

  /// A `cluster` block as defined above. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<HciDeploymentSettingScaleUnitCluster> cluster,

  /// Whether to enable credential guard. Possible values are `true` and `false`. Defaults to `false`. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<bool?>? credentialGuardEnabled,

  /// Specifies the FQDN for deploying cluster. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> domainFqdn,

  /// Whether to enable drift control. Possible values are `true` and `false`. When set to `true`, the security baseline is re-applied regularly. Defaults to `true`. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<bool?>? driftControlEnabled,

  /// Whether to enable DRTM protection. Possible values are `true` and `false`. When set to `true`, Secure Boot is enabled on your Azure HCI cluster. This setting is hardware dependent. Defaults to `true`. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<bool?>? drtmProtectionEnabled,

  /// Whether to collect log data to facilitate quicker issue resolution. Possible values are `true` and `false`. Defaults to `true`. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<bool?>? episodicDataUploadEnabled,

  /// Whether to store data sent to Microsoft in EU. The log and diagnostic data is sent to the appropriate diagnostics servers depending upon where your cluster resides. Setting this to `false` results in all data sent to Microsoft to be stored outside of the EU. Possible values are `true` and `false`. Defaults to `false`. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<bool?>? euLocationEnabled,

  /// A `hostNetwork` block as defined above. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<HciDeploymentSettingScaleUnitHostNetwork>
  hostNetwork,

  /// Whether to enable HVCI protection. Possible values are `true` and `false`. When set to `true`, Hypervisor-protected Code Integrity is enabled on your Azure HCI cluster. Defaults to `true`. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<bool?>? hvciProtectionEnabled,

  /// One or more `infrastructureNetwork` blocks as defined above. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<
    List<HciDeploymentSettingScaleUnitInfrastructureNetwork>
  >
  infrastructureNetworks,

  /// Specifies the name prefix to deploy cluster. It must be 1-8 characters long and contain only letters, numbers and hyphens Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> namePrefix,

  /// A `optionalService` block as defined above. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<HciDeploymentSettingScaleUnitOptionalService>
  optionalService,

  /// One or more `physicalNode` blocks as defined above. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<List<HciDeploymentSettingScaleUnitPhysicalNode>>
  physicalNodes,

  /// The URI to the Key Vault or secret store. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> secretsLocation,

  /// Whether to enable side channel mitigation. Possible values are `true` and `false`. When set to `true`, all side channel mitigations are enabled on your Azure HCI cluster. Defaults to `true`. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<bool?>? sideChannelMitigationEnabled,

  /// Whether to enable SMB cluster encryption. Possible values are `true` and `false`. When set to `true`, cluster east-west traffic is encrypted. Defaults to `false`. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<bool?>? smbClusterEncryptionEnabled,

  /// Whether to enable SMB signing. Possible values are `true` and `false`. When set to `true`, the SMB default instance requires sign in for the client and server services. Defaults to `true`. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<bool?>? smbSigningEnabled,

  /// A `storage` block as defined below. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<HciDeploymentSettingScaleUnitStorage> storage,

  /// Whether the telemetry data will be sent to Microsoft. Possible values are `true` and `false`. Defaults to `true`. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<bool?>? streamingDataClientEnabled,

  /// Whether to enable WDAC. Possible values are `true` and `false`. When set to `true`, applications and the code that you can run on your Azure Stack HCI cluster are limited. Defaults to `true`. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<bool?>? wdacEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryOrganizationalUnitPath':
          activeDirectoryOrganizationalUnitPath,
      'bitlockerBootVolumeEnabled': ?bitlockerBootVolumeEnabled,
      'bitlockerDataVolumeEnabled': ?bitlockerDataVolumeEnabled,
      'cluster':
          pulumi.Input.mapInputValue<
            HciDeploymentSettingScaleUnitCluster,
            Map<String, dynamic>
          >(cluster, (value) => value.toMap()),
      'credentialGuardEnabled': ?credentialGuardEnabled,
      'domainFqdn': domainFqdn,
      'driftControlEnabled': ?driftControlEnabled,
      'drtmProtectionEnabled': ?drtmProtectionEnabled,
      'episodicDataUploadEnabled': ?episodicDataUploadEnabled,
      'euLocationEnabled': ?euLocationEnabled,
      'hostNetwork':
          pulumi.Input.mapInputValue<
            HciDeploymentSettingScaleUnitHostNetwork,
            Map<String, dynamic>
          >(hostNetwork, (value) => value.toMap()),
      'hvciProtectionEnabled': ?hvciProtectionEnabled,
      'infrastructureNetworks':
          pulumi.Input.mapInputValue<
            List<HciDeploymentSettingScaleUnitInfrastructureNetwork>,
            List<Map<String, dynamic>>
          >(
            infrastructureNetworks,
            (value) =>
                pulumi.Input.encodeList<
                  HciDeploymentSettingScaleUnitInfrastructureNetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'namePrefix': namePrefix,
      'optionalService':
          pulumi.Input.mapInputValue<
            HciDeploymentSettingScaleUnitOptionalService,
            Map<String, dynamic>
          >(optionalService, (value) => value.toMap()),
      'physicalNodes':
          pulumi.Input.mapInputValue<
            List<HciDeploymentSettingScaleUnitPhysicalNode>,
            List<Map<String, dynamic>>
          >(
            physicalNodes,
            (value) =>
                pulumi.Input.encodeList<
                  HciDeploymentSettingScaleUnitPhysicalNode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secretsLocation': secretsLocation,
      'sideChannelMitigationEnabled': ?sideChannelMitigationEnabled,
      'smbClusterEncryptionEnabled': ?smbClusterEncryptionEnabled,
      'smbSigningEnabled': ?smbSigningEnabled,
      'storage':
          pulumi.Input.mapInputValue<
            HciDeploymentSettingScaleUnitStorage,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
      'streamingDataClientEnabled': ?streamingDataClientEnabled,
      'wdacEnabled': ?wdacEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryOrganizationalUnitPath: pulumi.decodeInput(
        map['activeDirectoryOrganizationalUnitPath'],
        pulumi.decodeString,
      ),
      bitlockerBootVolumeEnabled: pulumi.decodeOptionalInput(
        map['bitlockerBootVolumeEnabled'],
        pulumi.decodeBool,
      ),
      bitlockerDataVolumeEnabled: pulumi.decodeOptionalInput(
        map['bitlockerDataVolumeEnabled'],
        pulumi.decodeBool,
      ),
      cluster: pulumi.decodeObjectInput(
        map['cluster'],
        HciDeploymentSettingScaleUnitCluster.fromMap,
      ),
      credentialGuardEnabled: pulumi.decodeOptionalInput(
        map['credentialGuardEnabled'],
        pulumi.decodeBool,
      ),
      domainFqdn: pulumi.decodeInput(map['domainFqdn'], pulumi.decodeString),
      driftControlEnabled: pulumi.decodeOptionalInput(
        map['driftControlEnabled'],
        pulumi.decodeBool,
      ),
      drtmProtectionEnabled: pulumi.decodeOptionalInput(
        map['drtmProtectionEnabled'],
        pulumi.decodeBool,
      ),
      episodicDataUploadEnabled: pulumi.decodeOptionalInput(
        map['episodicDataUploadEnabled'],
        pulumi.decodeBool,
      ),
      euLocationEnabled: pulumi.decodeOptionalInput(
        map['euLocationEnabled'],
        pulumi.decodeBool,
      ),
      hostNetwork: pulumi.decodeObjectInput(
        map['hostNetwork'],
        HciDeploymentSettingScaleUnitHostNetwork.fromMap,
      ),
      hvciProtectionEnabled: pulumi.decodeOptionalInput(
        map['hvciProtectionEnabled'],
        pulumi.decodeBool,
      ),
      infrastructureNetworks: pulumi.decodeInput(
        map['infrastructureNetworks'],
        (value) => pulumi.decodeObjectList(
          value,
          HciDeploymentSettingScaleUnitInfrastructureNetwork.fromMap,
        ),
      ),
      namePrefix: pulumi.decodeInput(map['namePrefix'], pulumi.decodeString),
      optionalService: pulumi.decodeObjectInput(
        map['optionalService'],
        HciDeploymentSettingScaleUnitOptionalService.fromMap,
      ),
      physicalNodes: pulumi.decodeInput(
        map['physicalNodes'],
        (value) => pulumi.decodeObjectList(
          value,
          HciDeploymentSettingScaleUnitPhysicalNode.fromMap,
        ),
      ),
      secretsLocation: pulumi.decodeInput(
        map['secretsLocation'],
        pulumi.decodeString,
      ),
      sideChannelMitigationEnabled: pulumi.decodeOptionalInput(
        map['sideChannelMitigationEnabled'],
        pulumi.decodeBool,
      ),
      smbClusterEncryptionEnabled: pulumi.decodeOptionalInput(
        map['smbClusterEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      smbSigningEnabled: pulumi.decodeOptionalInput(
        map['smbSigningEnabled'],
        pulumi.decodeBool,
      ),
      storage: pulumi.decodeObjectInput(
        map['storage'],
        HciDeploymentSettingScaleUnitStorage.fromMap,
      ),
      streamingDataClientEnabled: pulumi.decodeOptionalInput(
        map['streamingDataClientEnabled'],
        pulumi.decodeBool,
      ),
      wdacEnabled: pulumi.decodeOptionalInput(
        map['wdacEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
