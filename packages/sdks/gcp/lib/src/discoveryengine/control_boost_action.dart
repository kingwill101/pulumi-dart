// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'control_boost_action_interpolation_boost_spec.dart';

class const ControlBoostAction({
  /// The data store to boost.
  required final pulumi.Input<String> dataStore,

  /// The filter to apply to the search results.
  required final pulumi.Input<String> filter,

  /// The fixed boost value to apply to the search results. Positive values will increase the relevance of the results, while negative values will decrease the relevance. The value must be between -100 and 100.
  final pulumi.Input<double?>? fixedBoost,

  /// The interpolation boost specification to apply to the search results.
  /// Structure is documented below.
  final pulumi.Input<ControlBoostActionInterpolationBoostSpec?>?
  interpolationBoostSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStore': dataStore,
      'filter': filter,
      'fixedBoost': ?fixedBoost,
      'interpolationBoostSpec':
          ?pulumi.Input.mapOptionalInputValue<
            ControlBoostActionInterpolationBoostSpec,
            Map<String, dynamic>
          >(interpolationBoostSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStore: pulumi.decodeInput(map['dataStore'], pulumi.decodeString),
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
      fixedBoost: pulumi.decodeOptionalInput(
        map['fixedBoost'],
        pulumi.decodeNumber,
      ),
      interpolationBoostSpec: pulumi.decodeOptionalObjectInput(
        map['interpolationBoostSpec'],
        ControlBoostActionInterpolationBoostSpec.fromMap,
      ),
    );
  }
}
