// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_capability_response.dart';

class const SkuZoneDetailResponse({
  /// The capabilities.
  final pulumi.Input<List<SkuCapabilityResponse>?>? capabilities,

  /// The name.
  final pulumi.Input<List<String>?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities':
          ?pulumi.Input.mapOptionalInputValue<
            List<SkuCapabilityResponse>,
            List<Map<String, dynamic>>
          >(
            capabilities,
            (value) =>
                pulumi.Input.encodeList<
                  SkuCapabilityResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeOptionalInput(
        map['capabilities'],
        (value) =>
            pulumi.decodeObjectList(value, SkuCapabilityResponse.fromMap),
      ),
      name: pulumi.decodeOptionalInput(
        map['name'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
