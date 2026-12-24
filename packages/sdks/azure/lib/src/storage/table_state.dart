// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_acl.dart';

/// Input properties used for looking up and filtering Table resources.
class const TableState({
  /// One or more `acl` blocks as defined below.
  final pulumi.Input<List<TableAcl>?>? acls,

  /// The name of the storage table. Only Alphanumeric characters allowed, starting with a letter. Must be unique within the storage account the table is located. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The Resource Manager ID of this Storage Table.
  final pulumi.Input<String?>? resourceManagerId,

  /// Specifies the ID of the storage account in which to create the storage table. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageAccountId,

  /// Specifies the storage account in which to create the storage table. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** This property is deprecated in favour of `storageAccountId` and will be removed in version 5.0 of the AzureRM Provider.
  final pulumi.Input<String?>? storageAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acls':
          ?pulumi.Input.mapOptionalInputValue<
            List<TableAcl>,
            List<Map<String, dynamic>>
          >(
            acls,
            (value) => pulumi.Input.encodeList<TableAcl, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'name': ?name,
      'resourceManagerId': ?resourceManagerId,
      'storageAccountId': ?storageAccountId,
      'storageAccountName': ?storageAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acls: pulumi.decodeOptionalInput(
        map['acls'],
        (value) => pulumi.decodeObjectList(value, TableAcl.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceManagerId: pulumi.decodeOptionalInput(
        map['resourceManagerId'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptionalInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
