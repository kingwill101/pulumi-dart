// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dev_center_sku_response.dart';

/// Result data returned by listSkusByProject.
class const ListSkusByProjectResult({
  /// URL to get the next set of results if there are any.
  final String? nextLink,

  /// Current page of results.
  final List<DevCenterSkuResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<DevCenterSkuResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(value, DevCenterSkuResponse.fromMap),
      ),
    );
  }
}
