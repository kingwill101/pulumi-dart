// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// Model representing Cache Node for ConnectedCache resource
class const CacheNodeOldResponseResponse({
  /// The error details
  final pulumi.Input<ErrorDetailResponse?>? error,

  /// The provisioned state of the resource
  required final pulumi.Input<String> provisioningState,

  /// status of the HTTP error code
  required final pulumi.Input<String> status,

  /// statusCode used to get code details of Mcc response object
  final pulumi.Input<String?>? statusCode,

  /// statusDetails used to get inner details of Mcc response object
  final pulumi.Input<String?>? statusDetails,

  /// statusText used to get status details in string format of Mcc response object
  final pulumi.Input<String?>? statusText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            ErrorDetailResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'status': status,
      'statusCode': ?statusCode,
      'statusDetails': ?statusDetails,
      'statusText': ?statusText,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusCode: pulumi.decodeOptionalInput(
        map['statusCode'],
        pulumi.decodeString,
      ),
      statusDetails: pulumi.decodeOptionalInput(
        map['statusDetails'],
        pulumi.decodeString,
      ),
      statusText: pulumi.decodeOptionalInput(
        map['statusText'],
        pulumi.decodeString,
      ),
    );
  }
}
