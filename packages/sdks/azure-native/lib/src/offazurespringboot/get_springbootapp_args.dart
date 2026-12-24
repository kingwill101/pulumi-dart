// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_offazurespringboot_get_springbootapp_args_doc}
/// Arguments for getSpringbootapp.
/// {@endtemplate}
/// {@macro pulumi_offazurespringboot_get_springbootapp_args_doc}
class const GetSpringbootappArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The springbootsites name.
  required final pulumi.Input<String> siteName,

  /// The springbootapps name.
  required final pulumi.Input<String> springbootappsName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'siteName': siteName,
      'springbootappsName': springbootappsName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteName: pulumi.decodeInput(map['siteName'], pulumi.decodeString),
      springbootappsName: pulumi.decodeInput(
        map['springbootappsName'],
        pulumi.decodeString,
      ),
    );
  }
}
