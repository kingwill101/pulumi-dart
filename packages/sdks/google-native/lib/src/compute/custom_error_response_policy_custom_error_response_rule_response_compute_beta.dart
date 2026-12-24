// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the mapping between the response code that will be returned along with the custom error content and the response code returned by the backend service.
class const CustomErrorResponsePolicyCustomErrorResponseRuleResponseComputeBeta({
  /// Valid values include: - A number between 400 and 599: For example 401 or 503, in which case the load balancer applies the policy if the error code exactly matches this value. - 5xx: Load Balancer will apply the policy if the backend service responds with any response code in the range of 500 to 599. - 4xx: Load Balancer will apply the policy if the backend service responds with any response code in the range of 400 to 499. Values must be unique within matchResponseCodes and across all errorResponseRules of CustomErrorResponsePolicy.
  required final pulumi.Input<List<String>> matchResponseCodes,

  /// The HTTP status code returned with the response containing the custom error content. If overrideResponseCode is not supplied, the same response code returned by the original backend bucket or backend service is returned to the client.
  required final pulumi.Input<int> overrideResponseCode,

  /// The full path to a file within backendBucket . For example: /errors/defaultError.html path must start with a leading slash. path cannot have trailing slashes. If the file is not available in backendBucket or the load balancer cannot reach the BackendBucket, a simple Not Found Error is returned to the client. The value must be from 1 to 1024 characters
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchResponseCodes': matchResponseCodes,
      'overrideResponseCode': overrideResponseCode,
      'path': path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchResponseCodes: pulumi.decodeInput(
        map['matchResponseCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      overrideResponseCode: pulumi.decodeInput(
        map['overrideResponseCode'],
        pulumi.decodeInt,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
