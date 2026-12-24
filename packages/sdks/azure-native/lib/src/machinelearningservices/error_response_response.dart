// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// Common error response for all Azure Resource Manager APIs to return error details for failed operations. (This also follows the OData error response format.).
class const ErrorResponseResponse({
  /// The error object.
  final pulumi.Input<ErrorDetailResponse?>? error,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            ErrorDetailResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
    );
  }
}
