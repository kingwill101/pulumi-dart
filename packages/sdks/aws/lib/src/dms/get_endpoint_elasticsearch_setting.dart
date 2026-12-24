// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEndpointElasticsearchSetting({
  required final pulumi.Input<String> endpointUri,
  required final pulumi.Input<int> errorRetryDuration,
  required final pulumi.Input<int> fullLoadErrorPercentage,
  required final pulumi.Input<String> serviceAccessRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointUri': endpointUri,
      'errorRetryDuration': errorRetryDuration,
      'fullLoadErrorPercentage': fullLoadErrorPercentage,
      'serviceAccessRoleArn': serviceAccessRoleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointUri: pulumi.decodeInput(map['endpointUri'], pulumi.decodeString),
      errorRetryDuration: pulumi.decodeInput(
        map['errorRetryDuration'],
        pulumi.decodeInt,
      ),
      fullLoadErrorPercentage: pulumi.decodeInput(
        map['fullLoadErrorPercentage'],
        pulumi.decodeInt,
      ),
      serviceAccessRoleArn: pulumi.decodeInput(
        map['serviceAccessRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}
