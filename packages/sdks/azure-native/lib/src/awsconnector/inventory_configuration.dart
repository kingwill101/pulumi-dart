// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'destination.dart';

/// Definition of InventoryConfiguration
class const InventoryConfiguration({
  /// Contains information about where to publish the inventory results. Specifies information about where to publish analysis or configuration results for an Amazon S3 bucket.
  final pulumi.Input<Destination?>? destination,

  /// Specifies whether the inventory is enabled or disabled. If set to ``True``, an inventory list is generated. If set to ``False``, no inventory list is generated.
  final pulumi.Input<bool?>? enabled,

  /// The ID used to identify the inventory configuration.
  final pulumi.Input<String?>? id,

  /// Object versions to include in the inventory list. If set to ``All``, the list includes all the object versions, which adds the version-related fields ``VersionId``, ``IsLatest``, and ``DeleteMarker`` to the list. If set to ``Current``, the list does not contain these version-related fields.
  final pulumi.Input<dynamic>? includedObjectVersions,

  /// Contains the optional fields that are included in the inventory results.
  final pulumi.Input<List<dynamic>?>? optionalFields,

  /// Specifies the inventory filter prefix.
  final pulumi.Input<String?>? prefix,

  /// Specifies the schedule for generating inventory results.
  final pulumi.Input<dynamic>? scheduleFrequency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          ?pulumi.Input.mapOptionalInputValue<
            Destination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'enabled': ?enabled,
      'id': ?id,
      'includedObjectVersions': ?includedObjectVersions,
      'optionalFields': ?optionalFields,
      'prefix': ?prefix,
      'scheduleFrequency': ?scheduleFrequency,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalObjectInput(
        map['destination'],
        Destination.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      includedObjectVersions: pulumi.decodeOptionalInput(
        map['includedObjectVersions'],
        (value) => value,
      ),
      optionalFields: pulumi.decodeOptionalInput(
        map['optionalFields'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      scheduleFrequency: pulumi.decodeOptionalInput(
        map['scheduleFrequency'],
        (value) => value,
      ),
    );
  }
}
