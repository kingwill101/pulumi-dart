// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_squota_info_dimensions_info.dart';
import 'get_squota_info_quota_increase_eligibility.dart';

/// Result data returned by getSQuotaInfo.
class const GetSQuotaInfoResult({
  /// (Output) The container type of the QuotaInfo.
  final String? containerType,

  /// The map of dimensions for this dimensions info. The key of a map entry is "region", "zone" or the name of a service specific dimension, and the value of a map entry is the value of the dimension. If a dimension does not appear in the map of dimensions, the dimensions info applies to all the dimension values except for those that have another DimenisonInfo instance configured for the specific value. Example: {"provider" : "Foo Inc"} where "provider" is a service specific dimension of a quota.
  final List<String>? dimensions,

  /// (Output) The collection of dimensions info ordered by their dimensions from more specific ones to less specific ones.
  final List<GetSQuotaInfoDimensionsInfo>? dimensionsInfos,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// (Output) Whether the quota is a concurrent quota. Concurrent quotas are enforced on the total number of concurrent operations in flight at any given time.
  final bool? isConcurrent,

  /// (Output) Whether the quota value is fixed or adjustable.
  final bool? isFixed,

  /// (Output) Whether this is a precise quota. A precise quota is tracked with absolute precision. In contrast, an imprecise quota is not tracked with precision.
  final bool? isPrecise,

  /// (Output) The metric of the quota. It specifies the resources consumption the quota is defined for, for example: `compute.googleapis.com/cpus`.
  final String? metric,

  /// (Output) The display name of the quota metric.
  final String? metricDisplayName,

  /// (Output) The unit in which the metric value is reported, e.g., `MByte`.
  final String? metricUnit,

  /// (Output) Resource name of this QuotaInfo, for example: `projects/123/locations/global/services/compute.googleapis.com/quotaInfos/CpusPerProjectPerRegion`.
  final String? name,
  final String? parent,

  /// (Output) The display name of the quota.
  final String? quotaDisplayName,
  final String? quotaId,

  /// (Output) Whether it is eligible to request a higher quota value for this quota.
  final List<GetSQuotaInfoQuotaIncreaseEligibility>? quotaIncreaseEligibilities,

  /// (Output) The reset time interval for the quota. Refresh interval applies to rate quota only. Example: "minute" for per minute, "day" for per day, or "10 seconds" for every 10 seconds.
  final String? refreshInterval,
  final String? service,

  /// (Output) URI to the page where users can request more quota for the cloud service, for example: `https://console.cloud.google.com/iam-admin/quotas`.
  final String? serviceRequestQuotaUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerType': ?containerType,
      'dimensions': ?dimensions,
      'dimensionsInfos': ?switch (dimensionsInfos) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSQuotaInfoDimensionsInfo,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'isConcurrent': ?isConcurrent,
      'isFixed': ?isFixed,
      'isPrecise': ?isPrecise,
      'metric': ?metric,
      'metricDisplayName': ?metricDisplayName,
      'metricUnit': ?metricUnit,
      'name': ?name,
      'parent': ?parent,
      'quotaDisplayName': ?quotaDisplayName,
      'quotaId': ?quotaId,
      'quotaIncreaseEligibilities': ?switch (quotaIncreaseEligibilities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSQuotaInfoQuotaIncreaseEligibility,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'refreshInterval': ?refreshInterval,
      'service': ?service,
      'serviceRequestQuotaUri': ?serviceRequestQuotaUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerType: pulumi.decodeOptional(
        map['containerType'],
        pulumi.decodeString,
      ),
      dimensions: pulumi.decodeOptional(
        map['dimensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dimensionsInfos: pulumi.decodeOptional(
        map['dimensionsInfos'],
        (value) =>
            pulumi.decodeObjectList(value, GetSQuotaInfoDimensionsInfo.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isConcurrent: pulumi.decodeOptional(
        map['isConcurrent'],
        pulumi.decodeBool,
      ),
      isFixed: pulumi.decodeOptional(map['isFixed'], pulumi.decodeBool),
      isPrecise: pulumi.decodeOptional(map['isPrecise'], pulumi.decodeBool),
      metric: pulumi.decodeOptional(map['metric'], pulumi.decodeString),
      metricDisplayName: pulumi.decodeOptional(
        map['metricDisplayName'],
        pulumi.decodeString,
      ),
      metricUnit: pulumi.decodeOptional(map['metricUnit'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
      quotaDisplayName: pulumi.decodeOptional(
        map['quotaDisplayName'],
        pulumi.decodeString,
      ),
      quotaId: pulumi.decodeOptional(map['quotaId'], pulumi.decodeString),
      quotaIncreaseEligibilities: pulumi.decodeOptional(
        map['quotaIncreaseEligibilities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSQuotaInfoQuotaIncreaseEligibility.fromMap,
        ),
      ),
      refreshInterval: pulumi.decodeOptional(
        map['refreshInterval'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeOptional(map['service'], pulumi.decodeString),
      serviceRequestQuotaUri: pulumi.decodeOptional(
        map['serviceRequestQuotaUri'],
        pulumi.decodeString,
      ),
    );
  }
}
