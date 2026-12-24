// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_upgrade.dart';
import 'identity.dart';
import 'license_profile_machine_instance_view.dart';
import 'location_data.dart';
import 'machine_extension_instance_view.dart';
import 'osprofile.dart';
import 'service_statuses.dart';

/// {@template pulumi_hybridcompute_machine_args_doc}
/// The set of arguments for Machine.
/// {@endtemplate}
/// {@macro pulumi_hybridcompute_machine_args_doc}
class const MachineArgs({
  /// The info of the machine w.r.t Agent Upgrade
  final pulumi.Input<AgentUpgrade?>? agentUpgrade,

  /// Public Key that the client provides to be used during initial resource onboarding
  final pulumi.Input<String?>? clientPublicKey,

  /// Expands referenced resources.
  final pulumi.Input<String?>? expand,

  /// Machine Extensions information (deprecated field)
  final pulumi.Input<List<MachineExtensionInstanceView>?>? extensions,

  /// Identity for the resource.
  final pulumi.Input<Identity?>? identity,

  /// Indicates which kind of Arc machine placement on-premises, such as HCI, SCVMM or VMware etc.
  final pulumi.Input<dynamic>? kind,

  /// Specifies the License related properties for a machine.
  final pulumi.Input<LicenseProfileMachineInstanceView?>? licenseProfile,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Metadata pertaining to the geographic location of the resource.
  final pulumi.Input<LocationData?>? locationData,

  /// The name of the hybrid machine.
  final pulumi.Input<String?>? machineName,

  /// Specifies whether any MS SQL instance is discovered on the machine.
  final pulumi.Input<String?>? mssqlDiscovered,

  /// Specifies the operating system settings for the hybrid machine.
  final pulumi.Input<OSProfile?>? osProfile,

  /// The type of Operating System (windows/linux).
  final pulumi.Input<String?>? osType,

  /// The resource id of the parent cluster (Azure HCI) this machine is assigned to, if any.
  final pulumi.Input<String?>? parentClusterResourceId,

  /// The resource id of the private link scope this machine is assigned to, if any.
  final pulumi.Input<String?>? privateLinkScopeResourceId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Statuses of dependent services that are reported back to ARM.
  final pulumi.Input<ServiceStatuses?>? serviceStatuses,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the hybrid machine unique ID.
  final pulumi.Input<String?>? vmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentUpgrade':
          ?pulumi.Input.mapOptionalInputValue<
            AgentUpgrade,
            Map<String, dynamic>
          >(agentUpgrade, (value) => value.toMap()),
      'clientPublicKey': ?clientPublicKey,
      'expand': ?expand,
      'extensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<MachineExtensionInstanceView>,
            List<Map<String, dynamic>>
          >(
            extensions,
            (value) =>
                pulumi.Input.encodeList<
                  MachineExtensionInstanceView,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'kind': ?kind,
      'licenseProfile':
          ?pulumi.Input.mapOptionalInputValue<
            LicenseProfileMachineInstanceView,
            Map<String, dynamic>
          >(licenseProfile, (value) => value.toMap()),
      'location': ?location,
      'locationData':
          ?pulumi.Input.mapOptionalInputValue<
            LocationData,
            Map<String, dynamic>
          >(locationData, (value) => value.toMap()),
      'machineName': ?machineName,
      'mssqlDiscovered': ?mssqlDiscovered,
      'osProfile':
          ?pulumi.Input.mapOptionalInputValue<OSProfile, Map<String, dynamic>>(
            osProfile,
            (value) => value.toMap(),
          ),
      'osType': ?osType,
      'parentClusterResourceId': ?parentClusterResourceId,
      'privateLinkScopeResourceId': ?privateLinkScopeResourceId,
      'resourceGroupName': resourceGroupName,
      'serviceStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceStatuses,
            Map<String, dynamic>
          >(serviceStatuses, (value) => value.toMap()),
      'tags': ?tags,
      'vmId': ?vmId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentUpgrade: pulumi.decodeOptionalObjectInput(
        map['agentUpgrade'],
        AgentUpgrade.fromMap,
      ),
      clientPublicKey: pulumi.decodeOptionalInput(
        map['clientPublicKey'],
        pulumi.decodeString,
      ),
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      extensions: pulumi.decodeOptionalInput(
        map['extensions'],
        (value) => pulumi.decodeObjectList(
          value,
          MachineExtensionInstanceView.fromMap,
        ),
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
      licenseProfile: pulumi.decodeOptionalObjectInput(
        map['licenseProfile'],
        LicenseProfileMachineInstanceView.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      locationData: pulumi.decodeOptionalObjectInput(
        map['locationData'],
        LocationData.fromMap,
      ),
      machineName: pulumi.decodeOptionalInput(
        map['machineName'],
        pulumi.decodeString,
      ),
      mssqlDiscovered: pulumi.decodeOptionalInput(
        map['mssqlDiscovered'],
        pulumi.decodeString,
      ),
      osProfile: pulumi.decodeOptionalObjectInput(
        map['osProfile'],
        OSProfile.fromMap,
      ),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      parentClusterResourceId: pulumi.decodeOptionalInput(
        map['parentClusterResourceId'],
        pulumi.decodeString,
      ),
      privateLinkScopeResourceId: pulumi.decodeOptionalInput(
        map['privateLinkScopeResourceId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceStatuses: pulumi.decodeOptionalObjectInput(
        map['serviceStatuses'],
        ServiceStatuses.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vmId: pulumi.decodeOptionalInput(map['vmId'], pulumi.decodeString),
    );
  }
}
