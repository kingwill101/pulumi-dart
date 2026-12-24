// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_error_details_response.dart';

/// Result data returned by getProjectCatalogEnvironmentDefinitionErrorDetails.
class const GetProjectCatalogEnvironmentDefinitionErrorDetailsResult({
  /// Errors associated with resources synchronized from the catalog.
  final List<CatalogErrorDetailsResponse>? errors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors': ?switch (errors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            CatalogErrorDetailsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeOptional(
        map['errors'],
        (value) =>
            pulumi.decodeObjectList(value, CatalogErrorDetailsResponse.fromMap),
      ),
    );
  }
}
