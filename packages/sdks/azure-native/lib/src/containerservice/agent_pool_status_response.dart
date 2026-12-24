// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// Contains read-only information about the Agent Pool.
class const AgentPoolStatusResponse({
  /// The error detail information of the agent pool. Preserves the detailed info of failure. If there was no error, this field is omitted.
  required final pulumi.Input<ErrorDetailResponse> provisioningError,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningError':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            provisioningError,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningError: pulumi.decodeObjectInput(
        map['provisioningError'],
        ErrorDetailResponse.fromMap,
      ),
    );
  }
}
