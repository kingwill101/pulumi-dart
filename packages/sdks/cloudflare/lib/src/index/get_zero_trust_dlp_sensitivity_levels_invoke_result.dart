// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dlp_sensitivity_levels_result.dart';

/// Result data returned by getZeroTrustDlpSensitivityLevels.
class const GetZeroTrustDlpSensitivityLevelsInvokeResult({
  final String? accountId,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The items returned by the data source
  final List<GetZeroTrustDlpSensitivityLevelsResult>? results,
  final String? sensitivityGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDlpSensitivityLevelsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sensitivityGroupId': ?sensitivityGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDlpSensitivityLevelsResult.fromMap,
        ),
      ),
      sensitivityGroupId: pulumi.decodeOptional(
        map['sensitivityGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
