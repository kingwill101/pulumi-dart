// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'requests_response.dart';

/// Resource Requests for the pool.
class const ResourcesResponse({
  /// Requests for capacity for the pool.
  final pulumi.Input<RequestsResponse?>? requests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requests':
          ?pulumi.Input.mapOptionalInputValue<
            RequestsResponse,
            Map<String, dynamic>
          >(requests, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requests: pulumi.decodeOptionalObjectInput(
        map['requests'],
        RequestsResponse.fromMap,
      ),
    );
  }
}
