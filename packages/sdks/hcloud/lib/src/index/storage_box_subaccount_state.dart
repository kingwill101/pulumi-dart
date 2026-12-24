// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_box_subaccount_access_settings.dart';

/// Input properties used for looking up and filtering StorageBoxSubaccount resources.
class const StorageBoxSubaccountState({
  /// Access settings for the Subaccount.
  final pulumi.Input<StorageBoxSubaccountAccessSettings?>? accessSettings,

  /// A description of the Storage Box Subaccount.
  final pulumi.Input<String?>? description,

  /// Home directory of the Storage Box Subaccount. The directory will be created if it doesn't exist yet. Must not include a leading slash (`/`).
  final pulumi.Input<String?>? homeDirectory,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Name of the Storage Box Subaccount.
  final pulumi.Input<String?>? name,

  /// Password of the Storage Box. For more details, see the [Storage Boxes password policy](https://docs.hetzner.cloud/reference/hetzner#storage-boxes-password-policy).
  final pulumi.Input<String?>? password,

  /// FQDN of the Storage Box Subaccount.
  final pulumi.Input<String?>? server,

  /// ID of the Storage Box.
  final pulumi.Input<int?>? storageBoxId,

  /// Username of the Storage Box Subaccount.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessSettings':
          ?pulumi.Input.mapOptionalInputValue<
            StorageBoxSubaccountAccessSettings,
            Map<String, dynamic>
          >(accessSettings, (value) => value.toMap()),
      'description': ?description,
      'homeDirectory': ?homeDirectory,
      'labels': ?labels,
      'name': ?name,
      'password': ?password,
      'server': ?server,
      'storageBoxId': ?storageBoxId,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessSettings: pulumi.decodeOptionalObjectInput(
        map['accessSettings'],
        StorageBoxSubaccountAccessSettings.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      homeDirectory: pulumi.decodeOptionalInput(
        map['homeDirectory'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      server: pulumi.decodeOptionalInput(map['server'], pulumi.decodeString),
      storageBoxId: pulumi.decodeOptionalInput(
        map['storageBoxId'],
        pulumi.decodeInt,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
