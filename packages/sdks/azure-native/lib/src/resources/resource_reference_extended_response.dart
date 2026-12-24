// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// The resourceId extended model. This is used to document failed resources with a resourceId and a corresponding error.
class const ResourceReferenceExtendedResponse({
  /// The error detail.
  required final pulumi.Input<ErrorDetailResponse> error,

  /// The ARM Resource ID of a resource managed by the deployment stack.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeObjectInput(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
