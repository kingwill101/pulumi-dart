// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'springbootservers_properties.dart';

/// {@template pulumi_offazurespringboot_springbootserver_args_doc}
/// The set of arguments for Springbootserver.
/// {@endtemplate}
/// {@macro pulumi_offazurespringboot_springbootserver_args_doc}
class const SpringbootserverArgs({
  /// The springbootservers resource definition.
  final pulumi.Input<SpringbootserversProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The springbootsites name.
  required final pulumi.Input<String> siteName,

  /// The springbootservers name.
  final pulumi.Input<String?>? springbootserversName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            SpringbootserversProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'siteName': siteName,
      'springbootserversName': ?springbootserversName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        SpringbootserversProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteName: pulumi.decodeInput(map['siteName'], pulumi.decodeString),
      springbootserversName: pulumi.decodeOptionalInput(
        map['springbootserversName'],
        pulumi.decodeString,
      ),
    );
  }
}
