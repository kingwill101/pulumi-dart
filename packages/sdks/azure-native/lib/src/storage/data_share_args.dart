// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_data_share_properties.dart';

/// {@template pulumi_storage_data_share_args_doc}
/// The set of arguments for DataShare.
/// {@endtemplate}
/// {@macro pulumi_storage_data_share_args_doc}
class const DataShareArgs({
  /// The name of the storage account within the specified resource group. Storage account names must be between 3 and 24 characters in length and use numbers and lower-case letters only.
  required final pulumi.Input<String> accountName,

  /// The name of the Storage DataShare.
  final pulumi.Input<String?>? dataShareName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The properties of the Storage DataShare.
  required final pulumi.Input<StorageDataShareProperties> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'dataShareName': ?dataShareName,
      'location': ?location,
      'properties':
          pulumi.Input.mapInputValue<
            StorageDataShareProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      dataShareName: pulumi.decodeOptionalInput(
        map['dataShareName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        StorageDataShareProperties.fromMap,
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
