// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_conflict_error_response.dart';
import 'catalog_error_details_response.dart';
import 'catalog_sync_error_response.dart';

/// Result data returned by getProjectCatalogSyncErrorDetails.
class const GetProjectCatalogSyncErrorDetailsResult({
  /// Catalog items that have conflicting names.
  final List<CatalogConflictErrorResponse>? conflicts,

  /// Errors that occured during synchronization.
  final List<CatalogSyncErrorResponse>? errors,

  /// Error information for the overall synchronization operation.
  final CatalogErrorDetailsResponse? operationError,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conflicts': ?switch (conflicts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            CatalogConflictErrorResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'errors': ?switch (errors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            CatalogSyncErrorResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'operationError': ?operationError?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conflicts: pulumi.decodeOptional(
        map['conflicts'],
        (value) => pulumi.decodeObjectList(
          value,
          CatalogConflictErrorResponse.fromMap,
        ),
      ),
      errors: pulumi.decodeOptional(
        map['errors'],
        (value) =>
            pulumi.decodeObjectList(value, CatalogSyncErrorResponse.fromMap),
      ),
      operationError: pulumi.decodeNullableObject(
        map['operationError'],
        CatalogErrorDetailsResponse.fromMap,
      ),
    );
  }
}
