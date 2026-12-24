// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_share_properties_response.dart';

/// File shares that can be mounted on container groups.
class const FileShareResponse({
  final pulumi.Input<String?>? name,
  final pulumi.Input<FileSharePropertiesResponse?>? properties,
  final pulumi.Input<String?>? resourceGroupName,
  final pulumi.Input<String?>? storageAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            FileSharePropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': ?resourceGroupName,
      'storageAccountName': ?storageAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        FileSharePropertiesResponse.fromMap,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptionalInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
