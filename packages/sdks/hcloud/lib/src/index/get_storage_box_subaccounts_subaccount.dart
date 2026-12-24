// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_storage_box_subaccounts_subaccount_access_settings.dart';

class const GetStorageBoxSubaccountsSubaccount({
  /// Access settings for the Subaccount.
  required final pulumi.Input<GetStorageBoxSubaccountsSubaccountAccessSettings>
  accessSettings,

  /// Description of the Storage Box Subaccount.
  required final pulumi.Input<String> description,

  /// Home directory of the Storage Box Subaccount.
  required final pulumi.Input<String> homeDirectory,

  /// ID of the Storage Box Subaccount.
  required final pulumi.Input<int> id,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  required final pulumi.Input<Map<String, String>> labels,

  /// Name of the Storage Box Subaccount.
  required final pulumi.Input<String> name,

  /// FQDN of the Storage Box Subaccount.
  required final pulumi.Input<String> server,

  /// ID of the Storage Box.
  required final pulumi.Input<int> storageBoxId,

  /// Username of the Storage Box Subaccount.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessSettings':
          pulumi.Input.mapInputValue<
            GetStorageBoxSubaccountsSubaccountAccessSettings,
            Map<String, dynamic>
          >(accessSettings, (value) => value.toMap()),
      'description': description,
      'homeDirectory': homeDirectory,
      'id': id,
      'labels': labels,
      'name': name,
      'server': server,
      'storageBoxId': storageBoxId,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessSettings: pulumi.decodeObjectInput(
        map['accessSettings'],
        GetStorageBoxSubaccountsSubaccountAccessSettings.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      homeDirectory: pulumi.decodeInput(
        map['homeDirectory'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
      storageBoxId: pulumi.decodeInput(map['storageBoxId'], pulumi.decodeInt),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
