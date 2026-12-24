// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'http_proxy_configuration.dart';
import 'managed_service_identity.dart';
import 'virtual_machine_instance_properties_hardware_profile.dart';
import 'virtual_machine_instance_properties_network_profile.dart';
import 'virtual_machine_instance_properties_os_profile.dart';
import 'virtual_machine_instance_properties_security_profile.dart';
import 'virtual_machine_instance_properties_storage_profile.dart';

/// {@template pulumi_azurestackhci_virtual_machine_instance_args_doc}
/// The set of arguments for VirtualMachineInstance.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_virtual_machine_instance_args_doc}
class VirtualMachineInstanceArgs {
  /// Boolean indicating whether this is an existing local virtual machine or if one should be created.
  final pulumi.Input<bool?>? createFromLocal;

  /// The extendedLocation of the resource.
  final pulumi.Input<ExtendedLocation?>? extendedLocation;

  /// HardwareProfile - Specifies the hardware settings for the virtual machine instance.
  final pulumi.Input<VirtualMachineInstancePropertiesHardwareProfile?>?
  hardwareProfile;

  /// HTTP Proxy configuration for the VM.
  final pulumi.Input<HttpProxyConfiguration?>? httpProxyConfig;

  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity;

  /// NetworkProfile - describes the network configuration the virtual machine instance
  final pulumi.Input<VirtualMachineInstancePropertiesNetworkProfile?>?
  networkProfile;

  /// OsProfile - describes the configuration of the operating system and sets login data
  final pulumi.Input<VirtualMachineInstancePropertiesOsProfile?>? osProfile;

  /// Unique identifier defined by ARC to identify the guest of the VM.
  final pulumi.Input<String?>? resourceUid;

  /// The fully qualified Azure Resource manager identifier of the resource.
  final pulumi.Input<String> resourceUri;

  /// SecurityProfile - Specifies the security settings for the virtual machine instance.
  final pulumi.Input<VirtualMachineInstancePropertiesSecurityProfile?>?
  securityProfile;

  /// StorageProfile - contains information about the disks and storage information for the virtual machine instance
  final pulumi.Input<VirtualMachineInstancePropertiesStorageProfile?>?
  storageProfile;

  /// Creates a new [VirtualMachineInstanceArgs].
  /// [createFromLocal] Boolean indicating whether this is an existing local virtual machine or if one should be created.
  /// [extendedLocation] The extendedLocation of the resource.
  /// [hardwareProfile] HardwareProfile - Specifies the hardware settings for the virtual machine instance.
  /// [httpProxyConfig] HTTP Proxy configuration for the VM.
  /// [identity] The managed service identities assigned to this resource.
  /// [networkProfile] NetworkProfile - describes the network configuration the virtual machine instance
  /// [osProfile] OsProfile - describes the configuration of the operating system and sets login data
  /// [resourceUid] Unique identifier defined by ARC to identify the guest of the VM.
  /// [resourceUri] The fully qualified Azure Resource manager identifier of the resource.
  /// [securityProfile] SecurityProfile - Specifies the security settings for the virtual machine instance.
  /// [storageProfile] StorageProfile - contains information about the disks and storage information for the virtual machine instance
  new({
    pulumi.Input<bool?>? createFromLocal,
    this.extendedLocation,
    this.hardwareProfile,
    this.httpProxyConfig,
    this.identity,
    this.networkProfile,
    this.osProfile,
    this.resourceUid,
    required this.resourceUri,
    this.securityProfile,
    this.storageProfile,
  }) : createFromLocal = createFromLocal ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createFromLocal': ?createFromLocal,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'hardwareProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineInstancePropertiesHardwareProfile,
            Map<String, dynamic>
          >(hardwareProfile, (value) => value.toMap()),
      'httpProxyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HttpProxyConfiguration,
            Map<String, dynamic>
          >(httpProxyConfig, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineInstancePropertiesNetworkProfile,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'osProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineInstancePropertiesOsProfile,
            Map<String, dynamic>
          >(osProfile, (value) => value.toMap()),
      'resourceUid': ?resourceUid,
      'resourceUri': resourceUri,
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineInstancePropertiesSecurityProfile,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineInstancePropertiesStorageProfile,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createFromLocal: pulumi.decodeOptionalInput(
        map['createFromLocal'],
        pulumi.decodeBool,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      hardwareProfile: pulumi.decodeOptionalObjectInput(
        map['hardwareProfile'],
        VirtualMachineInstancePropertiesHardwareProfile.fromMap,
      ),
      httpProxyConfig: pulumi.decodeOptionalObjectInput(
        map['httpProxyConfig'],
        HttpProxyConfiguration.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        VirtualMachineInstancePropertiesNetworkProfile.fromMap,
      ),
      osProfile: pulumi.decodeOptionalObjectInput(
        map['osProfile'],
        VirtualMachineInstancePropertiesOsProfile.fromMap,
      ),
      resourceUid: pulumi.decodeOptionalInput(
        map['resourceUid'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        VirtualMachineInstancePropertiesSecurityProfile.fromMap,
      ),
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        VirtualMachineInstancePropertiesStorageProfile.fromMap,
      ),
    );
  }
}
