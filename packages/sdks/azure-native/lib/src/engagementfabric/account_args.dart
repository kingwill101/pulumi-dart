// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku.dart';

/// {@template pulumi_engagementfabric_account_args_doc}
/// The set of arguments for Account.
/// {@endtemplate}
/// {@macro pulumi_engagementfabric_account_args_doc}
class const AccountArgs({
  /// Account Name
  final pulumi.Input<String?>? accountName,

  /// The location of the resource
  final pulumi.Input<String?>? location,

  /// Resource Group Name
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU of the resource
  required final pulumi.Input<SKU> sku,

  /// The tags of the resource
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sku': pulumi.Input.mapInputValue<SKU, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], SKU.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
