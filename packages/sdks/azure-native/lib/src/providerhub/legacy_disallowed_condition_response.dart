// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LegacyDisallowedConditionResponse({
  /// The disallowed legacy operations.
  final pulumi.Input<List<String>?>? disallowedLegacyOperations,

  /// Feature string.
  final pulumi.Input<String?>? feature,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disallowedLegacyOperations': ?disallowedLegacyOperations,
      'feature': ?feature,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disallowedLegacyOperations: pulumi.decodeOptionalInput(
        map['disallowedLegacyOperations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      feature: pulumi.decodeOptionalInput(map['feature'], pulumi.decodeString),
    );
  }
}
