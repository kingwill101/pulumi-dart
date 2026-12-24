// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'springbootapps_properties.dart';

/// {@template pulumi_offazurespringboot_springbootapp_args_doc}
/// The set of arguments for Springbootapp.
/// {@endtemplate}
/// {@macro pulumi_offazurespringboot_springbootapp_args_doc}
class const SpringbootappArgs({
  /// The springbootapps resource definition.
  final pulumi.Input<SpringbootappsProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The springbootsites name.
  required final pulumi.Input<String> siteName,

  /// The springbootapps name.
  final pulumi.Input<String?>? springbootappsName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            SpringbootappsProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'siteName': siteName,
      'springbootappsName': ?springbootappsName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        SpringbootappsProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteName: pulumi.decodeInput(map['siteName'], pulumi.decodeString),
      springbootappsName: pulumi.decodeOptionalInput(
        map['springbootappsName'],
        pulumi.decodeString,
      ),
    );
  }
}
