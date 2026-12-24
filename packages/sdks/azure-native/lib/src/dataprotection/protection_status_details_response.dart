// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_facing_error_response.dart';

/// Protection status details
class const ProtectionStatusDetailsResponse({
  /// Specifies the protection status error of the resource
  final pulumi.Input<UserFacingErrorResponse?>? errorDetails,

  /// Specifies the protection status of the resource
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorDetails':
          ?pulumi.Input.mapOptionalInputValue<
            UserFacingErrorResponse,
            Map<String, dynamic>
          >(errorDetails, (value) => value.toMap()),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorDetails: pulumi.decodeOptionalObjectInput(
        map['errorDetails'],
        UserFacingErrorResponse.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
