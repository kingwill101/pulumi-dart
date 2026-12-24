// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_offazurespringboot_get_springbootsite_args_doc}
/// Arguments for getSpringbootsite.
/// {@endtemplate}
/// {@macro pulumi_offazurespringboot_get_springbootsite_args_doc}
class const GetSpringbootsiteArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The springbootsites name.
  required final pulumi.Input<String> springbootsitesName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'springbootsitesName': springbootsitesName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      springbootsitesName: pulumi.decodeInput(
        map['springbootsitesName'],
        pulumi.decodeString,
      ),
    );
  }
}
