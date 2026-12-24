// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_link_member_properties.dart';

/// {@template pulumi_applink_app_link_member_args_doc}
/// The set of arguments for AppLinkMember.
/// {@endtemplate}
/// {@macro pulumi_applink_app_link_member_args_doc}
class const AppLinkMemberArgs({
  /// The name of the AppLinkMember
  final pulumi.Input<String?>? appLinkMemberName,

  /// The name of the AppLink
  required final pulumi.Input<String> appLinkName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The resource-specific properties for this resource.
  final pulumi.Input<AppLinkMemberProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appLinkMemberName': ?appLinkMemberName,
      'appLinkName': appLinkName,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            AppLinkMemberProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appLinkMemberName: pulumi.decodeOptionalInput(
        map['appLinkMemberName'],
        pulumi.decodeString,
      ),
      appLinkName: pulumi.decodeInput(map['appLinkName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        AppLinkMemberProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
