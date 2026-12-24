// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointElasticsearchSettings({
  /// Endpoint for the OpenSearch cluster.
  required final pulumi.Input<String> endpointUri,

  /// Maximum number of seconds for which DMS retries failed API requests to the OpenSearch cluster. Default is `300`.
  final pulumi.Input<int?>? errorRetryDuration,

  /// Maximum percentage of records that can fail to be written before a full load operation stops. Default is `10`.
  final pulumi.Input<int?>? fullLoadErrorPercentage,

  /// ARN of the IAM Role with permissions to write to the OpenSearch cluster.
  required final pulumi.Input<String> serviceAccessRoleArn,

  /// Enable to migrate documentation using the documentation type `_doc`. OpenSearch and an Elasticsearch clusters only support the _doc documentation type in versions 7.x and later. The default value is `false`.
  final pulumi.Input<bool?>? useNewMappingType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointUri': endpointUri,
      'errorRetryDuration': ?errorRetryDuration,
      'fullLoadErrorPercentage': ?fullLoadErrorPercentage,
      'serviceAccessRoleArn': serviceAccessRoleArn,
      'useNewMappingType': ?useNewMappingType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointUri: pulumi.decodeInput(map['endpointUri'], pulumi.decodeString),
      errorRetryDuration: pulumi.decodeOptionalInput(
        map['errorRetryDuration'],
        pulumi.decodeInt,
      ),
      fullLoadErrorPercentage: pulumi.decodeOptionalInput(
        map['fullLoadErrorPercentage'],
        pulumi.decodeInt,
      ),
      serviceAccessRoleArn: pulumi.decodeInput(
        map['serviceAccessRoleArn'],
        pulumi.decodeString,
      ),
      useNewMappingType: pulumi.decodeOptionalInput(
        map['useNewMappingType'],
        pulumi.decodeBool,
      ),
    );
  }
}
