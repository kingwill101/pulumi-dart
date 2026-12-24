// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_shutdown_profile.dart';
import 'connection_profile.dart';
import 'identity.dart';
import 'lab_plan_network_profile.dart';
import 'support_info.dart';

/// {@template pulumi_labservices_lab_plan_args_doc}
/// The set of arguments for LabPlan.
/// {@endtemplate}
/// {@macro pulumi_labservices_lab_plan_args_doc}
class const LabPlanArgs({
  /// The allowed regions for the lab creator to use when creating labs using this lab plan.
  final pulumi.Input<List<String>?>? allowedRegions,

  /// The default lab shutdown profile. This can be changed on a lab resource and only provides a default profile.
  final pulumi.Input<AutoShutdownProfile?>? defaultAutoShutdownProfile,

  /// The default lab connection profile. This can be changed on a lab resource and only provides a default profile.
  final pulumi.Input<ConnectionProfile?>? defaultConnectionProfile,

  /// The lab plan network profile. To enforce lab network policies they must be defined here and cannot be changed when there are existing labs associated with this lab plan.
  final pulumi.Input<LabPlanNetworkProfile?>? defaultNetworkProfile,

  /// Managed Identity Information
  final pulumi.Input<Identity?>? identity,

  /// The name of the lab plan that uniquely identifies it within containing resource group. Used in resource URIs and in UI.
  final pulumi.Input<String?>? labPlanName,

  /// Base Url of the lms instance this lab plan can link lab rosters against.
  final pulumi.Input<String?>? linkedLmsInstance,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource ID of the Shared Image Gallery attached to this lab plan. When saving a lab template virtual machine image it will be persisted in this gallery. Shared images from the gallery can be made available to use when creating new labs.
  final pulumi.Input<String?>? sharedGalleryId,

  /// Support contact information and instructions for users of the lab plan. This information is displayed to lab owners and virtual machine users for all labs in the lab plan.
  final pulumi.Input<SupportInfo?>? supportInfo,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedRegions': ?allowedRegions,
      'defaultAutoShutdownProfile':
          ?pulumi.Input.mapOptionalInputValue<
            AutoShutdownProfile,
            Map<String, dynamic>
          >(defaultAutoShutdownProfile, (value) => value.toMap()),
      'defaultConnectionProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfile,
            Map<String, dynamic>
          >(defaultConnectionProfile, (value) => value.toMap()),
      'defaultNetworkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            LabPlanNetworkProfile,
            Map<String, dynamic>
          >(defaultNetworkProfile, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'labPlanName': ?labPlanName,
      'linkedLmsInstance': ?linkedLmsInstance,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sharedGalleryId': ?sharedGalleryId,
      'supportInfo':
          ?pulumi.Input.mapOptionalInputValue<
            SupportInfo,
            Map<String, dynamic>
          >(supportInfo, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedRegions: pulumi.decodeOptionalInput(
        map['allowedRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultAutoShutdownProfile: pulumi.decodeOptionalObjectInput(
        map['defaultAutoShutdownProfile'],
        AutoShutdownProfile.fromMap,
      ),
      defaultConnectionProfile: pulumi.decodeOptionalObjectInput(
        map['defaultConnectionProfile'],
        ConnectionProfile.fromMap,
      ),
      defaultNetworkProfile: pulumi.decodeOptionalObjectInput(
        map['defaultNetworkProfile'],
        LabPlanNetworkProfile.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      labPlanName: pulumi.decodeOptionalInput(
        map['labPlanName'],
        pulumi.decodeString,
      ),
      linkedLmsInstance: pulumi.decodeOptionalInput(
        map['linkedLmsInstance'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sharedGalleryId: pulumi.decodeOptionalInput(
        map['sharedGalleryId'],
        pulumi.decodeString,
      ),
      supportInfo: pulumi.decodeOptionalObjectInput(
        map['supportInfo'],
        SupportInfo.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
