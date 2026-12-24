// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dedicated_inference_sizes_size.dart';

/// Result data returned by getDedicatedInferenceSizes.
class const GetDedicatedInferenceSizesResult({
  /// The list of region slugs where dedicated inference endpoints can be deployed.
  final List<String>? enabledRegions,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The list of available GPU sizes. Each element contains:
  final List<GetDedicatedInferenceSizesSize>? sizes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabledRegions': ?enabledRegions,
      'id': ?id,
      'sizes': ?switch (sizes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDedicatedInferenceSizesSize,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledRegions: pulumi.decodeOptional(
        map['enabledRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      sizes: pulumi.decodeOptional(
        map['sizes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedInferenceSizesSize.fromMap,
        ),
      ),
    );
  }
}
