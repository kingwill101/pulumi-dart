// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_quota_usage_metric.dart';

/// Result data returned by getServiceQuota.
class const GetServiceQuotaResult({
  /// Whether the service quota is adjustable.
  final bool? adjustable,

  /// ARN of the service quota.
  final String? arn,

  /// Default value of the service quota.
  final double? defaultValue,

  /// Whether the service quota is global for the AWS account.
  final bool? globalQuota,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? quotaCode,
  final String? quotaName,
  final String? region,
  final String? serviceCode,

  /// Name of the service.
  final String? serviceName,

  /// Information about the measurement.
  final List<GetServiceQuotaUsageMetric>? usageMetrics,

  /// Current value of the service quota.
  final double? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adjustable': ?adjustable,
      'arn': ?arn,
      'defaultValue': ?defaultValue,
      'globalQuota': ?globalQuota,
      'id': ?id,
      'quotaCode': ?quotaCode,
      'quotaName': ?quotaName,
      'region': ?region,
      'serviceCode': ?serviceCode,
      'serviceName': ?serviceName,
      'usageMetrics': ?switch (usageMetrics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceQuotaUsageMetric,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adjustable: pulumi.decodeOptional(map['adjustable'], pulumi.decodeBool),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      defaultValue: pulumi.decodeOptional(
        map['defaultValue'],
        pulumi.decodeNumber,
      ),
      globalQuota: pulumi.decodeOptional(map['globalQuota'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      quotaCode: pulumi.decodeOptional(map['quotaCode'], pulumi.decodeString),
      quotaName: pulumi.decodeOptional(map['quotaName'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      serviceCode: pulumi.decodeOptional(
        map['serviceCode'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeOptional(
        map['serviceName'],
        pulumi.decodeString,
      ),
      usageMetrics: pulumi.decodeOptional(
        map['usageMetrics'],
        (value) =>
            pulumi.decodeObjectList(value, GetServiceQuotaUsageMetric.fromMap),
      ),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeNumber),
    );
  }
}
