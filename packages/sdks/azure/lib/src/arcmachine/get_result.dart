// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent.dart';
import 'get_cloud_metadata.dart';
import 'get_identity.dart';
import 'get_location_data.dart';
import 'get_os_profile.dart';
import 'get_service_status.dart';

/// Result data returned by get.
class const GetResult({
  /// Specifies the AD fully qualified display name.
  final String? activeDirectoryFqdn,

  /// The Azure Arc machine agent full version.
  final String? agentVersion,

  /// A `agent` block as defined below.
  final List<GetAgent>? agents,

  /// Public Key that the client provides to be used during initial resource onboarding.
  final String? clientPublicKey,

  /// A `cloudMetadata` block as defined below.
  final List<GetCloudMetadata>? cloudMetadatas,

  /// A `detectedProperties` block as defined below.
  final Map<String, String>? detectedProperties,

  /// Specifies the Azure Arc machine display name.
  final String? displayName,

  /// Specifies the DNS fully qualified display name.
  final String? dnsFqdn,

  /// Specifies the Windows domain name.
  final String? domainName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `identity` block as defined below.
  final List<GetIdentity>? identities,

  /// The time of the last status change.
  final String? lastStatusChangeTime,

  /// The Azure Region where the Azure Arc machine exists.
  final String? location,

  /// A `locationData` block as defined below.
  final List<GetLocationData>? locationDatas,

  /// Specifies the Azure Arc machine fully qualified display name.
  final String? machineFqdn,

  /// Specifies whether any MS SQL instance is discovered on the machine.
  final bool? mssqlDiscovered,

  /// A canonical name for the geographic or physical location.
  final String? name,

  /// The Operating System running on the Azure Arc machine.
  final String? osName,

  /// A `osProfile` block as defined below.
  final List<GetOsProfile>? osProfiles,

  /// Specifies the Operating System product SKU.
  final String? osSku,

  /// The type of Operating System. Possible values are `windows` and `linux`.
  final String? osType,

  /// The version of Operating System running on the Azure Arc machine.
  final String? osVersion,

  /// The resource id of the parent cluster (Azure HCI) this machine is assigned to, if any.
  final String? parentClusterResourceId,

  /// The resource id of the parent cluster (Azure HCI) this machine is assigned to, if any.
  final String? privateLinkScopeResourceId,
  final String? resourceGroupName,

  /// A `serviceStatus` block as defined below.
  final List<GetServiceStatus>? serviceStatuses,

  /// The current status of the service.
  final String? status,

  /// A mapping of tags assigned to the Hybrid Compute.
  final Map<String, String>? tags,

  /// Specifies the Azure Arc machine unique ID.
  final String? vmId,

  /// Specifies the Arc Machine's unique SMBIOS ID.
  final String? vmUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryFqdn': ?activeDirectoryFqdn,
      'agentVersion': ?agentVersion,
      'agents': ?switch (agents) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAgent, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'clientPublicKey': ?clientPublicKey,
      'cloudMetadatas': ?switch (cloudMetadatas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetCloudMetadata, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'detectedProperties': ?detectedProperties,
      'displayName': ?displayName,
      'dnsFqdn': ?dnsFqdn,
      'domainName': ?domainName,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'lastStatusChangeTime': ?lastStatusChangeTime,
      'location': ?location,
      'locationDatas': ?switch (locationDatas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetLocationData, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'machineFqdn': ?machineFqdn,
      'mssqlDiscovered': ?mssqlDiscovered,
      'name': ?name,
      'osName': ?osName,
      'osProfiles': ?switch (osProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetOsProfile, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'osSku': ?osSku,
      'osType': ?osType,
      'osVersion': ?osVersion,
      'parentClusterResourceId': ?parentClusterResourceId,
      'privateLinkScopeResourceId': ?privateLinkScopeResourceId,
      'resourceGroupName': ?resourceGroupName,
      'serviceStatuses': ?switch (serviceStatuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceStatus, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'status': ?status,
      'tags': ?tags,
      'vmId': ?vmId,
      'vmUuid': ?vmUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryFqdn: pulumi.decodeOptional(
        map['activeDirectoryFqdn'],
        pulumi.decodeString,
      ),
      agentVersion: pulumi.decodeOptional(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      agents: pulumi.decodeOptional(
        map['agents'],
        (value) => pulumi.decodeObjectList(value, GetAgent.fromMap),
      ),
      clientPublicKey: pulumi.decodeOptional(
        map['clientPublicKey'],
        pulumi.decodeString,
      ),
      cloudMetadatas: pulumi.decodeOptional(
        map['cloudMetadatas'],
        (value) => pulumi.decodeObjectList(value, GetCloudMetadata.fromMap),
      ),
      detectedProperties: pulumi.decodeOptional(
        map['detectedProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      dnsFqdn: pulumi.decodeOptional(map['dnsFqdn'], pulumi.decodeString),
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, GetIdentity.fromMap),
      ),
      lastStatusChangeTime: pulumi.decodeOptional(
        map['lastStatusChangeTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      locationDatas: pulumi.decodeOptional(
        map['locationDatas'],
        (value) => pulumi.decodeObjectList(value, GetLocationData.fromMap),
      ),
      machineFqdn: pulumi.decodeOptional(
        map['machineFqdn'],
        pulumi.decodeString,
      ),
      mssqlDiscovered: pulumi.decodeOptional(
        map['mssqlDiscovered'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      osName: pulumi.decodeOptional(map['osName'], pulumi.decodeString),
      osProfiles: pulumi.decodeOptional(
        map['osProfiles'],
        (value) => pulumi.decodeObjectList(value, GetOsProfile.fromMap),
      ),
      osSku: pulumi.decodeOptional(map['osSku'], pulumi.decodeString),
      osType: pulumi.decodeOptional(map['osType'], pulumi.decodeString),
      osVersion: pulumi.decodeOptional(map['osVersion'], pulumi.decodeString),
      parentClusterResourceId: pulumi.decodeOptional(
        map['parentClusterResourceId'],
        pulumi.decodeString,
      ),
      privateLinkScopeResourceId: pulumi.decodeOptional(
        map['privateLinkScopeResourceId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceStatuses: pulumi.decodeOptional(
        map['serviceStatuses'],
        (value) => pulumi.decodeObjectList(value, GetServiceStatus.fromMap),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vmId: pulumi.decodeOptional(map['vmId'], pulumi.decodeString),
      vmUuid: pulumi.decodeOptional(map['vmUuid'], pulumi.decodeString),
    );
  }
}
