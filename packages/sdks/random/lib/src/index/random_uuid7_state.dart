// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RandomUuid7 resources.
class const RandomUuid7State({
  /// Arbitrary map of values that, when changed, will trigger recreation of resource. See the main provider documentation for more information.
  final pulumi.Input<Map<String, String>?>? keepers,

  /// The generated uuid presented in string format.
  final pulumi.Input<String?>? result,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keepers': ?keepers, 'result': ?result};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keepers: pulumi.decodeOptionalInput(
        map['keepers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      result: pulumi.decodeOptionalInput(map['result'], pulumi.decodeString),
    );
  }
}
