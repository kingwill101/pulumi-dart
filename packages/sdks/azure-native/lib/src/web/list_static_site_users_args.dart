// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_list_static_site_users_args_doc}
/// Arguments for listStaticSiteUsers.
/// {@endtemplate}
/// {@macro pulumi_web_list_static_site_users_args_doc}
class const ListStaticSiteUsersArgs({
  /// The auth provider for the users.
  required final pulumi.Input<String> authprovider,
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authprovider': authprovider,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authprovider: pulumi.decodeInput(
        map['authprovider'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
