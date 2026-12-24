// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LegacyDisallowedCondition({
  /// The disallowed legacy operations.
  final pulumi.Input<List<dynamic>?>? disallowedLegacyOperations,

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
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      feature: pulumi.decodeOptionalInput(map['feature'], pulumi.decodeString),
    );
  }
}
