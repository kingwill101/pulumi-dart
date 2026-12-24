// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_variation_value.dart';

class const FeatureVariation({
  /// The name of the variation. Minimum length of `1`. Maximum length of `127`.
  required final pulumi.Input<String> name,

  /// A block that specifies the value assigned to this variation. Detailed below
  required final pulumi.Input<FeatureVariationValue> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'value':
          pulumi.Input.mapInputValue<
            FeatureVariationValue,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeObjectInput(
        map['value'],
        FeatureVariationValue.fromMap,
      ),
    );
  }
}
