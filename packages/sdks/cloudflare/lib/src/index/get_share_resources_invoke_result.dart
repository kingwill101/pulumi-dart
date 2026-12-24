// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_share_resources_result.dart';

/// Result data returned by getShareResources.
class const GetShareResourcesInvokeResult({
  /// Account identifier.
  final String? accountId,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Filter share resources by resource_type.
  /// Available values: "custom-ruleset", "gateway-policy", "gateway-destination-ip", "gateway-block-page-settings", "gateway-extended-email-matching", "idp-federation-grant", "trust-grant".
  final String? resourceType,

  /// The items returned by the data source
  final List<GetShareResourcesResult>? results,

  /// Share identifier tag.
  final String? shareId,

  /// Filter share resources by status.
  /// Available values: "active", "deleting", "deleted".
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'resourceType': ?resourceType,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetShareResourcesResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'shareId': ?shareId,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      resourceType: pulumi.decodeOptional(
        map['resourceType'],
        pulumi.decodeString,
      ),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetShareResourcesResult.fromMap),
      ),
      shareId: pulumi.decodeOptional(map['shareId'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
