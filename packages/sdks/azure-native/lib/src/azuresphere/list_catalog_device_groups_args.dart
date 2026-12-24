// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azuresphere_list_catalog_device_groups_args_doc}
/// Arguments for listCatalogDeviceGroups.
/// {@endtemplate}
/// {@macro pulumi_azuresphere_list_catalog_device_groups_args_doc}
class const ListCatalogDeviceGroupsArgs({
  /// Name of catalog
  required final pulumi.Input<String> catalogName,

  /// Device Group name.
  final pulumi.Input<String?>? deviceGroupName,

  /// Filter the result list using the given expression
  final pulumi.Input<String?>? filter,

  /// The maximum number of result items per page.
  final pulumi.Input<int?>? maxpagesize,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The number of result items to skip.
  final pulumi.Input<int?>? skip,

  /// The number of result items to return.
  final pulumi.Input<int?>? top,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogName': catalogName,
      'deviceGroupName': ?deviceGroupName,
      'filter': ?filter,
      'maxpagesize': ?maxpagesize,
      'resourceGroupName': resourceGroupName,
      'skip': ?skip,
      'top': ?top,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogName: pulumi.decodeInput(map['catalogName'], pulumi.decodeString),
      deviceGroupName: pulumi.decodeOptionalInput(
        map['deviceGroupName'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      maxpagesize: pulumi.decodeOptionalInput(
        map['maxpagesize'],
        pulumi.decodeInt,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skip: pulumi.decodeOptionalInput(map['skip'], pulumi.decodeInt),
      top: pulumi.decodeOptionalInput(map['top'], pulumi.decodeInt),
    );
  }
}
