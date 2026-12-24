// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_details_response.dart';

/// Result data returned by listRedisEnterpriseSkusForScaling.
class const ListRedisEnterpriseSkusForScalingResult({
  /// List of SKUS available to scale up or scale down.
  final List<SkuDetailsResponse>? skus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'skus': ?switch (skus) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SkuDetailsResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      skus: pulumi.decodeOptional(
        map['skus'],
        (value) => pulumi.decodeObjectList(value, SkuDetailsResponse.fromMap),
      ),
    );
  }
}
