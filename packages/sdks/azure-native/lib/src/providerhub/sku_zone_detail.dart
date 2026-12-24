// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_capability.dart';

class const SkuZoneDetail({
  /// The capabilities.
  final pulumi.Input<List<SkuCapability>?>? capabilities,

  /// The name.
  final pulumi.Input<List<String>?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities':
          ?pulumi.Input.mapOptionalInputValue<
            List<SkuCapability>,
            List<Map<String, dynamic>>
          >(
            capabilities,
            (value) =>
                pulumi.Input.encodeList<SkuCapability, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeOptionalInput(
        map['capabilities'],
        (value) => pulumi.decodeObjectList(value, SkuCapability.fromMap),
      ),
      name: pulumi.decodeOptionalInput(
        map['name'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
