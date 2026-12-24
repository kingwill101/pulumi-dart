// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guest_oscustomization_response.dart';
import 'resource_pool_response.dart';
import 'virtual_disk_controller_response.dart';
import 'virtual_disk_response.dart';
import 'virtual_nic_response.dart';

/// Result data returned by getVirtualMachine.
class const GetVirtualMachineResult({
  /// The amount of memory
  final int? amountOfRam,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The list of Virtual Disks' Controllers
  final List<VirtualDiskControllerResponse>? controllers,

  /// Virtual machine properties
  final GuestOSCustomizationResponse? customization,

  /// The list of Virtual Disks
  final List<VirtualDiskResponse>? disks,

  /// The DNS name of Virtual Machine in VCenter
  final String? dnsname,

  /// Expose Guest OS or not
  final bool? exposeToGuestVM,

  /// The path to virtual machine folder in VCenter
  final String? folder,

  /// The name of Guest OS
  final String? guestOS,

  /// The Guest OS type
  final String? guestOSType,

  /// /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/virtualMachines/{virtualMachineName}
  final String? id,

  /// Azure region
  final String? location,

  /// {virtualMachineName}
  final String? name,

  /// The list of Virtual NICs
  final List<VirtualNicResponse>? nics,

  /// The number of CPU cores
  final int? numberOfCores,

  /// Password for login. Deprecated - use customization property
  final String? password,

  /// Private Cloud Id
  final String? privateCloudId,

  /// The provisioning status of the resource
  final String? provisioningState,

  /// The public ip of Virtual Machine
  final String? publicIP,

  /// Virtual Machines Resource Pool
  final ResourcePoolResponse? resourcePool,

  /// The status of Virtual machine
  final String? status,

  /// The list of tags
  final Map<String, String>? tags,

  /// Virtual Machine Template Id
  final String? templateId,

  /// {resourceProviderNamespace}/{resourceType}
  final String? type,

  /// Username for login. Deprecated - use customization property
  final String? username,

  /// The list of Virtual VSphere Networks
  final List<String>? vSphereNetworks,

  /// The internal id of Virtual Machine in VCenter
  final String? vmId,

  /// VMware tools version
  final String? vmwaretools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amountOfRam': ?amountOfRam,
      'azureApiVersion': ?azureApiVersion,
      'controllers': ?switch (controllers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VirtualDiskControllerResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'customization': ?customization?.toMap(),
      'disks': ?switch (disks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<VirtualDiskResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'dnsname': ?dnsname,
      'exposeToGuestVM': ?exposeToGuestVM,
      'folder': ?folder,
      'guestOS': ?guestOS,
      'guestOSType': ?guestOSType,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'nics': ?switch (nics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<VirtualNicResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'numberOfCores': ?numberOfCores,
      'password': ?password,
      'privateCloudId': ?privateCloudId,
      'provisioningState': ?provisioningState,
      'publicIP': ?publicIP,
      'resourcePool': ?resourcePool?.toMap(),
      'status': ?status,
      'tags': ?tags,
      'templateId': ?templateId,
      'type': ?type,
      'username': ?username,
      'vSphereNetworks': ?vSphereNetworks,
      'vmId': ?vmId,
      'vmwaretools': ?vmwaretools,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amountOfRam: pulumi.decodeOptional(map['amountOfRam'], pulumi.decodeInt),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      controllers: pulumi.decodeOptional(
        map['controllers'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualDiskControllerResponse.fromMap,
        ),
      ),
      customization: pulumi.decodeNullableObject(
        map['customization'],
        GuestOSCustomizationResponse.fromMap,
      ),
      disks: pulumi.decodeOptional(
        map['disks'],
        (value) => pulumi.decodeObjectList(value, VirtualDiskResponse.fromMap),
      ),
      dnsname: pulumi.decodeOptional(map['dnsname'], pulumi.decodeString),
      exposeToGuestVM: pulumi.decodeOptional(
        map['exposeToGuestVM'],
        pulumi.decodeBool,
      ),
      folder: pulumi.decodeOptional(map['folder'], pulumi.decodeString),
      guestOS: pulumi.decodeOptional(map['guestOS'], pulumi.decodeString),
      guestOSType: pulumi.decodeOptional(
        map['guestOSType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nics: pulumi.decodeOptional(
        map['nics'],
        (value) => pulumi.decodeObjectList(value, VirtualNicResponse.fromMap),
      ),
      numberOfCores: pulumi.decodeOptional(
        map['numberOfCores'],
        pulumi.decodeInt,
      ),
      password: pulumi.decodeOptional(map['password'], pulumi.decodeString),
      privateCloudId: pulumi.decodeOptional(
        map['privateCloudId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIP: pulumi.decodeOptional(map['publicIP'], pulumi.decodeString),
      resourcePool: pulumi.decodeNullableObject(
        map['resourcePool'],
        ResourcePoolResponse.fromMap,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templateId: pulumi.decodeOptional(map['templateId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      username: pulumi.decodeOptional(map['username'], pulumi.decodeString),
      vSphereNetworks: pulumi.decodeOptional(
        map['vSphereNetworks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vmId: pulumi.decodeOptional(map['vmId'], pulumi.decodeString),
      vmwaretools: pulumi.decodeOptional(
        map['vmwaretools'],
        pulumi.decodeString,
      ),
    );
  }
}
