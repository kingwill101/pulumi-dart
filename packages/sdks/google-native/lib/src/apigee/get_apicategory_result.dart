// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_api_category_response.dart';

/// Result data returned by getApicategory.
class const GetApicategoryResult({
  /// The API category resource.
  final GoogleCloudApigeeV1ApiCategoryResponse? data,

  /// Unique error code for the request, if any.
  final String? errorCode,

  /// Description of the operation.
  final String? message,

  /// Unique ID of the request.
  final String? requestId,

  /// Status of the operation.
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': ?data?.toMap(),
      'errorCode': ?errorCode,
      'message': ?message,
      'requestId': ?requestId,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeNullableObject(
        map['data'],
        GoogleCloudApigeeV1ApiCategoryResponse.fromMap,
      ),
      errorCode: pulumi.decodeOptional(map['errorCode'], pulumi.decodeString),
      message: pulumi.decodeOptional(map['message'], pulumi.decodeString),
      requestId: pulumi.decodeOptional(map['requestId'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
