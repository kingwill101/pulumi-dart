// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicequotas_service_quota_service_quota_args_doc}
/// The set of arguments for ServiceQuota.
/// {@endtemplate}
/// {@macro pulumi_servicequotas_service_quota_service_quota_args_doc}
class const ServiceQuotaArgs({
  /// Code of the service quota to track. For example: `L-F678F1CE`. Available values can be found with the [AWS CLI service-quotas list-service-quotas command](https://docs.aws.amazon.com/cli/latest/reference/service-quotas/list-service-quotas.html).
  required final pulumi.Input<String> quotaCode,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Code of the service to track. For example: `vpc`. Available values can be found with the [AWS CLI service-quotas list-services command](https://docs.aws.amazon.com/cli/latest/reference/service-quotas/list-services.html).
  required final pulumi.Input<String> serviceCode,

  /// Float specifying the desired value for the service quota. If the desired value is higher than the current value, a quota increase request is submitted. When a known request is submitted and pending, the value reflects the desired value of the pending request.
  required final pulumi.Input<double> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'quotaCode': quotaCode,
      'region': ?region,
      'serviceCode': serviceCode,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      quotaCode: pulumi.decodeInput(map['quotaCode'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceCode: pulumi.decodeInput(map['serviceCode'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeNumber),
    );
  }
}
