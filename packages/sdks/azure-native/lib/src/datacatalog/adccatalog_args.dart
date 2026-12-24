// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'principals.dart';

/// {@template pulumi_datacatalog_adccatalog_args_doc}
/// The set of arguments for ADCCatalog.
/// {@endtemplate}
/// {@macro pulumi_datacatalog_adccatalog_args_doc}
class const ADCCatalogArgs({
  /// Azure data catalog admin list.
  final pulumi.Input<List<Principals>?>? admins,

  /// The name of the data catalog in the specified subscription and resource group.
  final pulumi.Input<String?>? catalogName,

  /// Automatic unit adjustment enabled or not.
  final pulumi.Input<bool?>? enableAutomaticUnitAdjustment,

  /// Resource location
  final pulumi.Input<String?>? location,

  /// The name of the resource group within the user's subscription. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure data catalog SKU.
  final pulumi.Input<dynamic>? sku,

  /// Azure data catalog provision status.
  final pulumi.Input<bool?>? successfullyProvisioned,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,

  /// Azure data catalog units.
  final pulumi.Input<int?>? units,

  /// Azure data catalog user list.
  final pulumi.Input<List<Principals>?>? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'admins':
          ?pulumi.Input.mapOptionalInputValue<
            List<Principals>,
            List<Map<String, dynamic>>
          >(
            admins,
            (value) =>
                pulumi.Input.encodeList<Principals, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'catalogName': ?catalogName,
      'enableAutomaticUnitAdjustment': ?enableAutomaticUnitAdjustment,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sku': ?sku,
      'successfullyProvisioned': ?successfullyProvisioned,
      'tags': ?tags,
      'units': ?units,
      'users':
          ?pulumi.Input.mapOptionalInputValue<
            List<Principals>,
            List<Map<String, dynamic>>
          >(
            users,
            (value) =>
                pulumi.Input.encodeList<Principals, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      admins: pulumi.decodeOptionalInput(
        map['admins'],
        (value) => pulumi.decodeObjectList(value, Principals.fromMap),
      ),
      catalogName: pulumi.decodeOptionalInput(
        map['catalogName'],
        pulumi.decodeString,
      ),
      enableAutomaticUnitAdjustment: pulumi.decodeOptionalInput(
        map['enableAutomaticUnitAdjustment'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], (value) => value),
      successfullyProvisioned: pulumi.decodeOptionalInput(
        map['successfullyProvisioned'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      units: pulumi.decodeOptionalInput(map['units'], pulumi.decodeInt),
      users: pulumi.decodeOptionalInput(
        map['users'],
        (value) => pulumi.decodeObjectList(value, Principals.fromMap),
      ),
    );
  }
}
