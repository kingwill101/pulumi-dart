// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicequotas_get_service_quota_get_service_quota_args_doc}
/// Arguments for getServiceQuota.
/// {@endtemplate}
/// {@macro pulumi_servicequotas_get_service_quota_get_service_quota_args_doc}
class const GetServiceQuotaArgs({
  /// Quota code within the service. When configured, the data source directly looks up the service quota. Available values can be found with the [AWS CLI service-quotas list-service-quotas command](https://docs.aws.amazon.com/cli/latest/reference/service-quotas/list-service-quotas.html). One of `quotaCode` or `quotaName` must be specified.
  final pulumi.Input<String?>? quotaCode,

  /// Quota name within the service. When configured, the data source searches through all service quotas to find the matching quota name. Available values can be found with the [AWS CLI service-quotas list-service-quotas command](https://docs.aws.amazon.com/cli/latest/reference/service-quotas/list-service-quotas.html). One of `quotaName` or `quotaCode` must be specified.
  ///
  /// &gt; *NOTE:* Either `quotaCode` or `quotaName` must be configured.
  final pulumi.Input<String?>? quotaName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Service code for the quota. Available values can be found with the `aws.servicequotas.getService` data source or [AWS CLI service-quotas list-services command](https://docs.aws.amazon.com/cli/latest/reference/service-quotas/list-services.html).
  required final pulumi.Input<String> serviceCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'quotaCode': ?quotaCode,
      'quotaName': ?quotaName,
      'region': ?region,
      'serviceCode': serviceCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      quotaCode: pulumi.decodeOptionalInput(
        map['quotaCode'],
        pulumi.decodeString,
      ),
      quotaName: pulumi.decodeOptionalInput(
        map['quotaName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceCode: pulumi.decodeInput(map['serviceCode'], pulumi.decodeString),
    );
  }
}
