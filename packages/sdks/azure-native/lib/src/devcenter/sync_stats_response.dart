// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Stats of the synchronization.
class const SyncStatsResponse({
  /// Count of catalog items added during synchronization.
  required final pulumi.Input<int> added,

  /// Count of catalog items removed during synchronization.
  required final pulumi.Input<int> removed,

  /// Indicates catalog item types that were synced.
  final pulumi.Input<List<String>?>? syncedCatalogItemTypes,

  /// Count of synchronization errors that occured during synchronization.
  required final pulumi.Input<int> synchronizationErrors,

  /// Count of catalog items that were unchanged during synchronization.
  required final pulumi.Input<int> unchanged,

  /// Count of catalog items updated during synchronization.
  required final pulumi.Input<int> updated,

  /// Count of catalog items that had validation errors during synchronization.
  required final pulumi.Input<int> validationErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'added': added,
      'removed': removed,
      'syncedCatalogItemTypes': ?syncedCatalogItemTypes,
      'synchronizationErrors': synchronizationErrors,
      'unchanged': unchanged,
      'updated': updated,
      'validationErrors': validationErrors,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      added: pulumi.decodeInput(map['added'], pulumi.decodeInt),
      removed: pulumi.decodeInput(map['removed'], pulumi.decodeInt),
      syncedCatalogItemTypes: pulumi.decodeOptionalInput(
        map['syncedCatalogItemTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      synchronizationErrors: pulumi.decodeInput(
        map['synchronizationErrors'],
        pulumi.decodeInt,
      ),
      unchanged: pulumi.decodeInput(map['unchanged'], pulumi.decodeInt),
      updated: pulumi.decodeInput(map['updated'], pulumi.decodeInt),
      validationErrors: pulumi.decodeInput(
        map['validationErrors'],
        pulumi.decodeInt,
      ),
    );
  }
}
