// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_container.dart';
import 'group_diagnostics.dart';
import 'group_dns_config.dart';
import 'group_exposed_port.dart';
import 'group_identity.dart';
import 'group_image_registry_credential.dart';
import 'group_init_container.dart';

/// Input properties used for looking up and filtering Group resources.
class const GroupState({
  /// The definition of a container that is part of the group as documented in the `container` block below. Changing this forces a new resource to be created.
  final pulumi.Input<List<GroupContainer>?>? containers,

  /// A `diagnostics` block as documented below. Changing this forces a new resource to be created.
  final pulumi.Input<GroupDiagnostics?>? diagnostics,

  /// A `dnsConfig` block as documented below. Changing this forces a new resource to be created.
  final pulumi.Input<GroupDnsConfig?>? dnsConfig,

  /// The DNS label/name for the container group's IP. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** DNS label/name is not supported when deploying to virtual networks.
  final pulumi.Input<String?>? dnsNameLabel,

  /// The value representing the security enum. `Noreuse`, `ResourceGroupReuse`, `SubscriptionReuse`, `TenantReuse` or `Unsecure`. Defaults to `Unsecure`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? dnsNameLabelReusePolicy,

  /// Zero or more `exposedPort` blocks as defined below. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The `exposedPort` can only contain ports that are also exposed on one or more containers in the group.
  final pulumi.Input<List<GroupExposedPort>?>? exposedPorts,

  /// The FQDN of the container group derived from `dnsNameLabel`.
  final pulumi.Input<String?>? fqdn,

  /// An `identity` block as defined below.
  final pulumi.Input<GroupIdentity?>? identity,

  /// An `imageRegistryCredential` block as documented below. Changing this forces a new resource to be created.
  final pulumi.Input<List<GroupImageRegistryCredential>?>?
  imageRegistryCredentials,

  /// The definition of an init container that is part of the group as documented in the `initContainer` block below. Changing this forces a new resource to be created.
  final pulumi.Input<List<GroupInitContainer>?>? initContainers,

  /// The IP address allocated to the container group.
  final pulumi.Input<String?>? ipAddress,

  /// Specifies the IP address type of the container. `Public`, `Private` or `None`. Changing this forces a new resource to be created. If set to `Private`, `subnetIds` also needs to be set. Defaults to `Public`.
  ///
  /// &gt; **Note:** `dnsNameLabel` and `osType` set to `windows` are not compatible with `Private` `ipAddressType`
  final pulumi.Input<String?>? ipAddressType,

  /// The Key Vault key URI for CMK encryption. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? keyVaultKeyId,

  /// The user assigned identity that has access to the Key Vault Key. If not specified, the RP principal named "Azure Container Instance Service" will be used instead. Make sure the identity has the proper `keyPermissions` set, at least with `Get`, `UnwrapKey`, `WrapKey` and `GetRotationPolicy`.
  final pulumi.Input<String?>? keyVaultUserAssignedIdentityId,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Container Group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? networkProfileId,

  /// The OS for the container group. Allowed values are `Linux` and `Windows`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** if `osType` is set to `Windows` currently only a single `container` block is supported. Windows containers are not supported in virtual networks.
  final pulumi.Input<String?>? osType,

  /// The priority of the Container Group. Possible values are `Regular` and `Spot`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** When `priority` is set to `Spot`, the `ipAddressType` has to be `None`.
  final pulumi.Input<String?>? priority,

  /// The name of the resource group in which to create the Container Group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// Restart policy for the container group. Allowed values are `Always`, `Never`, `OnFailure`. Defaults to `Always`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? restartPolicy,

  /// Specifies the sku of the Container Group. Possible values are `Confidential`, `Dedicated` and `Standard`. Defaults to `Standard`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sku,

  /// The subnet resource IDs for a container group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? subnetIds,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A list of Availability Zones in which this Container Group is located. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containers':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupContainer>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<GroupContainer, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'diagnostics':
          ?pulumi.Input.mapOptionalInputValue<
            GroupDiagnostics,
            Map<String, dynamic>
          >(diagnostics, (value) => value.toMap()),
      'dnsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GroupDnsConfig,
            Map<String, dynamic>
          >(dnsConfig, (value) => value.toMap()),
      'dnsNameLabel': ?dnsNameLabel,
      'dnsNameLabelReusePolicy': ?dnsNameLabelReusePolicy,
      'exposedPorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupExposedPort>,
            List<Map<String, dynamic>>
          >(
            exposedPorts,
            (value) =>
                pulumi.Input.encodeList<GroupExposedPort, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'fqdn': ?fqdn,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            GroupIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'imageRegistryCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupImageRegistryCredential>,
            List<Map<String, dynamic>>
          >(
            imageRegistryCredentials,
            (value) =>
                pulumi.Input.encodeList<
                  GroupImageRegistryCredential,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'initContainers':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupInitContainer>,
            List<Map<String, dynamic>>
          >(
            initContainers,
            (value) =>
                pulumi.Input.encodeList<
                  GroupInitContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipAddress': ?ipAddress,
      'ipAddressType': ?ipAddressType,
      'keyVaultKeyId': ?keyVaultKeyId,
      'keyVaultUserAssignedIdentityId': ?keyVaultUserAssignedIdentityId,
      'location': ?location,
      'name': ?name,
      'networkProfileId': ?networkProfileId,
      'osType': ?osType,
      'priority': ?priority,
      'resourceGroupName': ?resourceGroupName,
      'restartPolicy': ?restartPolicy,
      'sku': ?sku,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containers: pulumi.decodeOptionalInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(value, GroupContainer.fromMap),
      ),
      diagnostics: pulumi.decodeOptionalObjectInput(
        map['diagnostics'],
        GroupDiagnostics.fromMap,
      ),
      dnsConfig: pulumi.decodeOptionalObjectInput(
        map['dnsConfig'],
        GroupDnsConfig.fromMap,
      ),
      dnsNameLabel: pulumi.decodeOptionalInput(
        map['dnsNameLabel'],
        pulumi.decodeString,
      ),
      dnsNameLabelReusePolicy: pulumi.decodeOptionalInput(
        map['dnsNameLabelReusePolicy'],
        pulumi.decodeString,
      ),
      exposedPorts: pulumi.decodeOptionalInput(
        map['exposedPorts'],
        (value) => pulumi.decodeObjectList(value, GroupExposedPort.fromMap),
      ),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        GroupIdentity.fromMap,
      ),
      imageRegistryCredentials: pulumi.decodeOptionalInput(
        map['imageRegistryCredentials'],
        (value) => pulumi.decodeObjectList(
          value,
          GroupImageRegistryCredential.fromMap,
        ),
      ),
      initContainers: pulumi.decodeOptionalInput(
        map['initContainers'],
        (value) => pulumi.decodeObjectList(value, GroupInitContainer.fromMap),
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      keyVaultKeyId: pulumi.decodeOptionalInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      keyVaultUserAssignedIdentityId: pulumi.decodeOptionalInput(
        map['keyVaultUserAssignedIdentityId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkProfileId: pulumi.decodeOptionalInput(
        map['networkProfileId'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      restartPolicy: pulumi.decodeOptionalInput(
        map['restartPolicy'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
