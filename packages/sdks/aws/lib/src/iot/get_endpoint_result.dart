// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEndpoint.
class const GetEndpointResult({
  /// Endpoint based on `endpointType`:
  /// * No `endpointType`: Either `iot:Data` or `iot:Data-ATS` [depending on region](https://aws.amazon.com/blogs/iot/aws-iot-core-ats-endpoints/)
  /// * `iot:CredentialsProvider`: `IDENTIFIER.credentials.iot.REGION.amazonaws.com`
  /// * `iot:Data`: `IDENTIFIER.iot.REGION.amazonaws.com`
  /// * `iot:Data-ATS`: `IDENTIFIER-ats.iot.REGION.amazonaws.com`
  /// * `iot:Jobs`: `IDENTIFIER.jobs.iot.REGION.amazonaws.com`
  final String? endpointAddress,
  final String? endpointType,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointAddress': ?endpointAddress,
      'endpointType': ?endpointType,
      'id': ?id,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointAddress: pulumi.decodeOptional(
        map['endpointAddress'],
        pulumi.decodeString,
      ),
      endpointType: pulumi.decodeOptional(
        map['endpointType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
