// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UnitKindOutputVariableMappingTo({
  /// Alias of the dependency that the inputVariable will pass its value to
  required final pulumi.Input<String> dependency,

  /// Tells App Lifecycle Manager if this mapping should be used during lookup or not
  final pulumi.Input<bool?>? ignoreForLookup,

  /// Name of the inputVariable on the dependency
  required final pulumi.Input<String> inputVariable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dependency': dependency,
      'ignoreForLookup': ?ignoreForLookup,
      'inputVariable': inputVariable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dependency: pulumi.decodeInput(map['dependency'], pulumi.decodeString),
      ignoreForLookup: pulumi.decodeOptionalInput(
        map['ignoreForLookup'],
        pulumi.decodeBool,
      ),
      inputVariable: pulumi.decodeInput(
        map['inputVariable'],
        pulumi.decodeString,
      ),
    );
  }
}
