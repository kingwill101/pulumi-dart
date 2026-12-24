// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy.dart';

/// {@template pulumi_devcenter_curation_profile_args_doc}
/// The set of arguments for CurationProfile.
/// {@endtemplate}
/// {@macro pulumi_devcenter_curation_profile_args_doc}
class const CurationProfileArgs({
  /// The name of the curation profile.
  final pulumi.Input<String?>? curationProfileName,

  /// The name of the devcenter.
  required final pulumi.Input<String> devCenterName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource policies that are a part of this curation profile.
  final pulumi.Input<List<ResourcePolicy>?>? resourcePolicies,

  /// Resources that have access to the shared resources that are a part of this curation profile.
  final pulumi.Input<List<String>?>? scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'curationProfileName': ?curationProfileName,
      'devCenterName': devCenterName,
      'resourceGroupName': resourceGroupName,
      'resourcePolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourcePolicy>,
            List<Map<String, dynamic>>
          >(
            resourcePolicies,
            (value) =>
                pulumi.Input.encodeList<ResourcePolicy, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'scopes': ?scopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      curationProfileName: pulumi.decodeOptionalInput(
        map['curationProfileName'],
        pulumi.decodeString,
      ),
      devCenterName: pulumi.decodeInput(
        map['devCenterName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourcePolicies: pulumi.decodeOptionalInput(
        map['resourcePolicies'],
        (value) => pulumi.decodeObjectList(value, ResourcePolicy.fromMap),
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
