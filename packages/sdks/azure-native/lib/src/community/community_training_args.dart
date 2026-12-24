// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_configuration_properties.dart';
import 'sku.dart';

/// {@template pulumi_community_community_training_args_doc}
/// The set of arguments for CommunityTraining.
/// {@endtemplate}
/// {@macro pulumi_community_community_training_args_doc}
class const CommunityTrainingArgs({
  /// The name of the Community Training Resource
  final pulumi.Input<String?>? communityTrainingName,

  /// To indicate whether the Community Training instance has Disaster Recovery enabled
  required final pulumi.Input<bool> disasterRecoveryEnabled,

  /// The identity configuration of the Community Training resource
  required final pulumi.Input<IdentityConfigurationProperties>
  identityConfiguration,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The email address of the portal admin
  required final pulumi.Input<String> portalAdminEmailAddress,

  /// The portal name (website name) of the Community Training instance
  required final pulumi.Input<String> portalName,

  /// The email address of the portal owner. Will be used as the primary contact
  required final pulumi.Input<String> portalOwnerEmailAddress,

  /// The organization name of the portal owner
  required final pulumi.Input<String> portalOwnerOrganizationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU (Stock Keeping Unit) assigned to this resource.
  final pulumi.Input<Sku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// To indicate whether the Community Training instance has Zone Redundancy enabled
  required final pulumi.Input<bool> zoneRedundancyEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communityTrainingName': ?communityTrainingName,
      'disasterRecoveryEnabled': disasterRecoveryEnabled,
      'identityConfiguration':
          pulumi.Input.mapInputValue<
            IdentityConfigurationProperties,
            Map<String, dynamic>
          >(identityConfiguration, (value) => value.toMap()),
      'location': ?location,
      'portalAdminEmailAddress': portalAdminEmailAddress,
      'portalName': portalName,
      'portalOwnerEmailAddress': portalOwnerEmailAddress,
      'portalOwnerOrganizationName': portalOwnerOrganizationName,
      'resourceGroupName': resourceGroupName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
      'zoneRedundancyEnabled': zoneRedundancyEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communityTrainingName: pulumi.decodeOptionalInput(
        map['communityTrainingName'],
        pulumi.decodeString,
      ),
      disasterRecoveryEnabled: pulumi.decodeInput(
        map['disasterRecoveryEnabled'],
        pulumi.decodeBool,
      ),
      identityConfiguration: pulumi.decodeObjectInput(
        map['identityConfiguration'],
        IdentityConfigurationProperties.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      portalAdminEmailAddress: pulumi.decodeInput(
        map['portalAdminEmailAddress'],
        pulumi.decodeString,
      ),
      portalName: pulumi.decodeInput(map['portalName'], pulumi.decodeString),
      portalOwnerEmailAddress: pulumi.decodeInput(
        map['portalOwnerEmailAddress'],
        pulumi.decodeString,
      ),
      portalOwnerOrganizationName: pulumi.decodeInput(
        map['portalOwnerOrganizationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zoneRedundancyEnabled: pulumi.decodeInput(
        map['zoneRedundancyEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
