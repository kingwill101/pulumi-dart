// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference.dart';

/// {@template pulumi_cdn_key_group_args_doc}
/// The set of arguments for KeyGroup.
/// {@endtemplate}
/// {@macro pulumi_cdn_key_group_args_doc}
class const KeyGroupArgs({
  /// Name of the KeyGroup under the profile.
  final pulumi.Input<String?>? keyGroupName,

  /// Names of UrlSigningKey type secret objects
  final pulumi.Input<List<ResourceReference>?>? keyReferences,

  /// Name of the Azure Front Door Standard or Azure Front Door Premium which is unique within the resource group.
  required final pulumi.Input<String> profileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyGroupName': ?keyGroupName,
      'keyReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceReference>,
            List<Map<String, dynamic>>
          >(
            keyReferences,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyGroupName: pulumi.decodeOptionalInput(
        map['keyGroupName'],
        pulumi.decodeString,
      ),
      keyReferences: pulumi.decodeOptionalInput(
        map['keyReferences'],
        (value) => pulumi.decodeObjectList(value, ResourceReference.fromMap),
      ),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
