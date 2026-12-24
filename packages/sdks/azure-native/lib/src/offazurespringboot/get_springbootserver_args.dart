// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_offazurespringboot_get_springbootserver_args_doc}
/// Arguments for getSpringbootserver.
/// {@endtemplate}
/// {@macro pulumi_offazurespringboot_get_springbootserver_args_doc}
class const GetSpringbootserverArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The springbootsites name.
  required final pulumi.Input<String> siteName,

  /// The springbootservers name.
  required final pulumi.Input<String> springbootserversName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'siteName': siteName,
      'springbootserversName': springbootserversName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteName: pulumi.decodeInput(map['siteName'], pulumi.decodeString),
      springbootserversName: pulumi.decodeInput(
        map['springbootserversName'],
        pulumi.decodeString,
      ),
    );
  }
}
