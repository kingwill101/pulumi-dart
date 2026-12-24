// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_quota_usage_metric.dart';

/// Input properties used for looking up and filtering ServiceQuota resources.
class const ServiceQuotaState({
  /// Whether the service quota can be increased.
  final pulumi.Input<bool?>? adjustable,

  /// ARN of the service quota.
  final pulumi.Input<String?>? arn,

  /// Default value of the service quota.
  final pulumi.Input<double?>? defaultValue,

  /// Code of the service quota to track. For example: `L-F678F1CE`. Available values can be found with the [AWS CLI service-quotas list-service-quotas command](https://docs.aws.amazon.com/cli/latest/reference/service-quotas/list-service-quotas.html).
  final pulumi.Input<String?>? quotaCode,

  /// Name of the quota.
  final pulumi.Input<String?>? quotaName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<String?>? requestId,
  final pulumi.Input<String?>? requestStatus,

  /// Code of the service to track. For example: `vpc`. Available values can be found with the [AWS CLI service-quotas list-services command](https://docs.aws.amazon.com/cli/latest/reference/service-quotas/list-services.html).
  final pulumi.Input<String?>? serviceCode,

  /// Name of the service.
  final pulumi.Input<String?>? serviceName,

  /// Information about the measurement.
  final pulumi.Input<List<ServiceQuotaUsageMetric>?>? usageMetrics,

  /// Float specifying the desired value for the service quota. If the desired value is higher than the current value, a quota increase request is submitted. When a known request is submitted and pending, the value reflects the desired value of the pending request.
  final pulumi.Input<double?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adjustable': ?adjustable,
      'arn': ?arn,
      'defaultValue': ?defaultValue,
      'quotaCode': ?quotaCode,
      'quotaName': ?quotaName,
      'region': ?region,
      'requestId': ?requestId,
      'requestStatus': ?requestStatus,
      'serviceCode': ?serviceCode,
      'serviceName': ?serviceName,
      'usageMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceQuotaUsageMetric>,
            List<Map<String, dynamic>>
          >(
            usageMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceQuotaUsageMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adjustable: pulumi.decodeOptionalInput(
        map['adjustable'],
        pulumi.decodeBool,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      defaultValue: pulumi.decodeOptionalInput(
        map['defaultValue'],
        pulumi.decodeNumber,
      ),
      quotaCode: pulumi.decodeOptionalInput(
        map['quotaCode'],
        pulumi.decodeString,
      ),
      quotaName: pulumi.decodeOptionalInput(
        map['quotaName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      requestStatus: pulumi.decodeOptionalInput(
        map['requestStatus'],
        pulumi.decodeString,
      ),
      serviceCode: pulumi.decodeOptionalInput(
        map['serviceCode'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
      usageMetrics: pulumi.decodeOptionalInput(
        map['usageMetrics'],
        (value) =>
            pulumi.decodeObjectList(value, ServiceQuotaUsageMetric.fromMap),
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeNumber),
    );
  }
}
