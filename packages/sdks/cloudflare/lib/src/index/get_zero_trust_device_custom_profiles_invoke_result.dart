// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_device_custom_profiles_result.dart';

/// Result data returned by getZeroTrustDeviceCustomProfiles.
class const GetZeroTrustDeviceCustomProfilesInvokeResult({
  final String? accountId,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Filter profiles by client type. When omitted, only WARP profiles are returned.
  /// Available values: "warp", "browserExtension".
  final String? profileType,

  /// The items returned by the data source
  final List<GetZeroTrustDeviceCustomProfilesResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'profileType': ?profileType,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDeviceCustomProfilesResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      profileType: pulumi.decodeOptional(
        map['profileType'],
        pulumi.decodeString,
      ),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDeviceCustomProfilesResult.fromMap,
        ),
      ),
    );
  }
}
