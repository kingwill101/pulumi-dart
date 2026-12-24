// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_error_details_response.dart';

/// An individual synchronization error.
class const CatalogSyncErrorResponse({
  /// Errors associated with the file.
  required final pulumi.Input<List<CatalogErrorDetailsResponse>> errorDetails,

  /// The path of the file the error is associated with.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorDetails':
          pulumi.Input.mapInputValue<
            List<CatalogErrorDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            errorDetails,
            (value) =>
                pulumi.Input.encodeList<
                  CatalogErrorDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'path': path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorDetails: pulumi.decodeInput(
        map['errorDetails'],
        (value) =>
            pulumi.decodeObjectList(value, CatalogErrorDetailsResponse.fromMap),
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
