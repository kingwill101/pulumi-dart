// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_squota_infos_quota_info_dimensions_info.dart';
import 'get_squota_infos_quota_info_quota_increase_eligibility.dart';

class const GetSQuotaInfosQuotaInfo({
  /// (Output) The container type of the QuotaInfo.
  required final pulumi.Input<String> containerType,

  /// The map of dimensions for this dimensions info. The key of a map entry is "region", "zone" or the name of a service specific dimension, and the value of a map entry is the value of the dimension. If a dimension does not appear in the map of dimensions, the dimensions info applies to all the dimension values except for those that have another DimenisonInfo instance configured for the specific value. Example: {"provider" : "Foo Inc"} where "provider" is a service specific dimension of a quota.
  required final pulumi.Input<List<String>> dimensions,

  /// (Output) The collection of dimensions info ordered by their dimensions from more specific ones to less specific ones.
  required final pulumi.Input<List<GetSQuotaInfosQuotaInfoDimensionsInfo>>
  dimensionsInfos,

  /// (Output) Whether the quota is a concurrent quota. Concurrent quotas are enforced on the total number of concurrent operations in flight at any given time.
  required final pulumi.Input<bool> isConcurrent,

  /// (Output) Whether the quota value is fixed or adjustable.
  required final pulumi.Input<bool> isFixed,

  /// (Output) Whether this is a precise quota. A precise quota is tracked with absolute precision. In contrast, an imprecise quota is not tracked with precision.
  required final pulumi.Input<bool> isPrecise,

  /// (Output) The metric of the quota. It specifies the resources consumption the quota is defined for, for example: `compute.googleapis.com/cpus`.
  required final pulumi.Input<String> metric,

  /// (Output) The display name of the quota metric.
  required final pulumi.Input<String> metricDisplayName,

  /// (Output) The unit in which the metric value is reported, e.g., `MByte`.
  required final pulumi.Input<String> metricUnit,

  /// (Output) Resource name of this QuotaInfo, for example: `projects/123/locations/global/services/compute.googleapis.com/quotaInfos/CpusPerProjectPerRegion`.
  required final pulumi.Input<String> name,

  /// (Output) The display name of the quota.
  required final pulumi.Input<String> quotaDisplayName,
  required final pulumi.Input<String> quotaId,

  /// (Output) Whether it is eligible to request a higher quota value for this quota.
  required final pulumi.Input<
    List<GetSQuotaInfosQuotaInfoQuotaIncreaseEligibility>
  >
  quotaIncreaseEligibilities,

  /// (Output) The reset time interval for the quota. Refresh interval applies to rate quota only. Example: "minute" for per minute, "day" for per day, or "10 seconds" for every 10 seconds.
  required final pulumi.Input<String> refreshInterval,

  /// The name of the service in which the quotas are defined.
  required final pulumi.Input<String> service,

  /// (Output) URI to the page where users can request more quota for the cloud service, for example: `https://console.cloud.google.com/iam-admin/quotas`.
  required final pulumi.Input<String> serviceRequestQuotaUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerType': containerType,
      'dimensions': dimensions,
      'dimensionsInfos':
          pulumi.Input.mapInputValue<
            List<GetSQuotaInfosQuotaInfoDimensionsInfo>,
            List<Map<String, dynamic>>
          >(
            dimensionsInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetSQuotaInfosQuotaInfoDimensionsInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isConcurrent': isConcurrent,
      'isFixed': isFixed,
      'isPrecise': isPrecise,
      'metric': metric,
      'metricDisplayName': metricDisplayName,
      'metricUnit': metricUnit,
      'name': name,
      'quotaDisplayName': quotaDisplayName,
      'quotaId': quotaId,
      'quotaIncreaseEligibilities':
          pulumi.Input.mapInputValue<
            List<GetSQuotaInfosQuotaInfoQuotaIncreaseEligibility>,
            List<Map<String, dynamic>>
          >(
            quotaIncreaseEligibilities,
            (value) =>
                pulumi.Input.encodeList<
                  GetSQuotaInfosQuotaInfoQuotaIncreaseEligibility,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'refreshInterval': refreshInterval,
      'service': service,
      'serviceRequestQuotaUri': serviceRequestQuotaUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerType: pulumi.decodeInput(
        map['containerType'],
        pulumi.decodeString,
      ),
      dimensions: pulumi.decodeInput(
        map['dimensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dimensionsInfos: pulumi.decodeInput(
        map['dimensionsInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSQuotaInfosQuotaInfoDimensionsInfo.fromMap,
        ),
      ),
      isConcurrent: pulumi.decodeInput(map['isConcurrent'], pulumi.decodeBool),
      isFixed: pulumi.decodeInput(map['isFixed'], pulumi.decodeBool),
      isPrecise: pulumi.decodeInput(map['isPrecise'], pulumi.decodeBool),
      metric: pulumi.decodeInput(map['metric'], pulumi.decodeString),
      metricDisplayName: pulumi.decodeInput(
        map['metricDisplayName'],
        pulumi.decodeString,
      ),
      metricUnit: pulumi.decodeInput(map['metricUnit'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      quotaDisplayName: pulumi.decodeInput(
        map['quotaDisplayName'],
        pulumi.decodeString,
      ),
      quotaId: pulumi.decodeInput(map['quotaId'], pulumi.decodeString),
      quotaIncreaseEligibilities: pulumi.decodeInput(
        map['quotaIncreaseEligibilities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSQuotaInfosQuotaInfoQuotaIncreaseEligibility.fromMap,
        ),
      ),
      refreshInterval: pulumi.decodeInput(
        map['refreshInterval'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
      serviceRequestQuotaUri: pulumi.decodeInput(
        map['serviceRequestQuotaUri'],
        pulumi.decodeString,
      ),
    );
  }
}
