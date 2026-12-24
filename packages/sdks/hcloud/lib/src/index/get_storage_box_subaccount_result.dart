// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_storage_box_subaccount_access_settings.dart';

/// Result data returned by getStorageBoxSubaccount.
class const GetStorageBoxSubaccountResult({
  /// Access settings for the Subaccount.
  final GetStorageBoxSubaccountAccessSettings? accessSettings,

  /// Description of the Storage Box Subaccount.
  final String? description,

  /// Home directory of the Storage Box Subaccount.
  final String? homeDirectory,

  /// ID of the Storage Box Subaccount.
  final int? id,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final Map<String, String>? labels,

  /// Name of the Storage Box Subaccount.
  final String? name,

  /// FQDN of the Storage Box Subaccount.
  final String? server,

  /// ID of the Storage Box.
  final int? storageBoxId,

  /// Username of the Storage Box Subaccount.
  final String? username,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/hetzner#label-selector).
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessSettings': ?accessSettings?.toMap(),
      'description': ?description,
      'homeDirectory': ?homeDirectory,
      'id': ?id,
      'labels': ?labels,
      'name': ?name,
      'server': ?server,
      'storageBoxId': ?storageBoxId,
      'username': ?username,
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessSettings: pulumi.decodeNullableObject(
        map['accessSettings'],
        GetStorageBoxSubaccountAccessSettings.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      homeDirectory: pulumi.decodeOptional(
        map['homeDirectory'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      server: pulumi.decodeOptional(map['server'], pulumi.decodeString),
      storageBoxId: pulumi.decodeOptional(
        map['storageBoxId'],
        pulumi.decodeInt,
      ),
      username: pulumi.decodeOptional(map['username'], pulumi.decodeString),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
