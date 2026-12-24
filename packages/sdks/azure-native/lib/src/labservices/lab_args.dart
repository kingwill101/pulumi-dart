// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_shutdown_profile.dart';
import 'connection_profile.dart';
import 'lab_network_profile.dart';
import 'roster_profile.dart';
import 'security_profile.dart';
import 'virtual_machine_profile.dart';

/// {@template pulumi_labservices_lab_args_doc}
/// The set of arguments for Lab.
/// {@endtemplate}
/// {@macro pulumi_labservices_lab_args_doc}
class const LabArgs({
  /// The resource auto shutdown configuration for the lab. This controls whether actions are taken on resources that are sitting idle.
  required final pulumi.Input<AutoShutdownProfile> autoShutdownProfile,

  /// The connection profile for the lab. This controls settings such as web access to lab resources or whether RDP or SSH ports are open.
  required final pulumi.Input<ConnectionProfile> connectionProfile,

  /// The description of the lab.
  final pulumi.Input<String?>? description,

  /// The name of the lab that uniquely identifies it within containing lab plan. Used in resource URIs.
  final pulumi.Input<String?>? labName,

  /// The ID of the lab plan. Used during resource creation to provide defaults and acts as a permission container when creating a lab via labs.azure.com. Setting a labPlanId on an existing lab provides organization..
  final pulumi.Input<String?>? labPlanId,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The network profile for the lab, typically applied via a lab plan. This profile cannot be modified once a lab has been created.
  final pulumi.Input<LabNetworkProfile?>? networkProfile,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The lab user list management profile.
  final pulumi.Input<RosterProfile?>? rosterProfile,

  /// The lab security profile.
  required final pulumi.Input<SecurityProfile> securityProfile,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The title of the lab.
  final pulumi.Input<String?>? title,

  /// The profile used for creating lab virtual machines.
  required final pulumi.Input<VirtualMachineProfile> virtualMachineProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoShutdownProfile':
          pulumi.Input.mapInputValue<AutoShutdownProfile, Map<String, dynamic>>(
            autoShutdownProfile,
            (value) => value.toMap(),
          ),
      'connectionProfile':
          pulumi.Input.mapInputValue<ConnectionProfile, Map<String, dynamic>>(
            connectionProfile,
            (value) => value.toMap(),
          ),
      'description': ?description,
      'labName': ?labName,
      'labPlanId': ?labPlanId,
      'location': ?location,
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            LabNetworkProfile,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'rosterProfile':
          ?pulumi.Input.mapOptionalInputValue<
            RosterProfile,
            Map<String, dynamic>
          >(rosterProfile, (value) => value.toMap()),
      'securityProfile':
          pulumi.Input.mapInputValue<SecurityProfile, Map<String, dynamic>>(
            securityProfile,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'title': ?title,
      'virtualMachineProfile':
          pulumi.Input.mapInputValue<
            VirtualMachineProfile,
            Map<String, dynamic>
          >(virtualMachineProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoShutdownProfile: pulumi.decodeObjectInput(
        map['autoShutdownProfile'],
        AutoShutdownProfile.fromMap,
      ),
      connectionProfile: pulumi.decodeObjectInput(
        map['connectionProfile'],
        ConnectionProfile.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      labName: pulumi.decodeOptionalInput(map['labName'], pulumi.decodeString),
      labPlanId: pulumi.decodeOptionalInput(
        map['labPlanId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        LabNetworkProfile.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rosterProfile: pulumi.decodeOptionalObjectInput(
        map['rosterProfile'],
        RosterProfile.fromMap,
      ),
      securityProfile: pulumi.decodeObjectInput(
        map['securityProfile'],
        SecurityProfile.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
      virtualMachineProfile: pulumi.decodeObjectInput(
        map['virtualMachineProfile'],
        VirtualMachineProfile.fromMap,
      ),
    );
  }
}
