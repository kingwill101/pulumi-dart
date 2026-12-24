// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_squota_infos_quota_info_dimensions_info_detail.dart';

class const GetSQuotaInfosQuotaInfoDimensionsInfo({
  /// The applicable regions or zones of this dimensions info. The field will be set to `['global']` for quotas that are not per region or per zone. Otherwise, it will be set to the list of locations this dimension info is applicable to.
  required final pulumi.Input<List<String>> applicableLocations,

  /// The quota details for a map of dimensions.
  required final pulumi.Input<List<GetSQuotaInfosQuotaInfoDimensionsInfoDetail>>
  details,

  /// The map of dimensions for this dimensions info. The key of a map entry is "region", "zone" or the name of a service specific dimension, and the value of a map entry is the value of the dimension. If a dimension does not appear in the map of dimensions, the dimensions info applies to all the dimension values except for those that have another DimenisonInfo instance configured for the specific value. Example: {"provider" : "Foo Inc"} where "provider" is a service specific dimension of a quota.
  required final pulumi.Input<Map<String, String>> dimensions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicableLocations': applicableLocations,
      'details':
          pulumi.Input.mapInputValue<
            List<GetSQuotaInfosQuotaInfoDimensionsInfoDetail>,
            List<Map<String, dynamic>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeList<
                  GetSQuotaInfosQuotaInfoDimensionsInfoDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dimensions': dimensions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicableLocations: pulumi.decodeInput(
        map['applicableLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      details: pulumi.decodeInput(
        map['details'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSQuotaInfosQuotaInfoDimensionsInfoDetail.fromMap,
        ),
      ),
      dimensions: pulumi.decodeInput(
        map['dimensions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
