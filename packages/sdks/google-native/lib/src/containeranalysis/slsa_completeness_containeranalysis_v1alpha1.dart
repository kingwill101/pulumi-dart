// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates that the builder claims certain fields in this message to be complete.
class const SlsaCompletenessContaineranalysisV1alpha1({
  /// If true, the builder claims that recipe.arguments is complete, meaning that all external inputs are properly captured in the recipe.
  final pulumi.Input<bool?>? arguments,

  /// If true, the builder claims that recipe.environment is claimed to be complete.
  final pulumi.Input<bool?>? environment,

  /// If true, the builder claims that materials are complete, usually through some controls to prevent network access. Sometimes called "hermetic".
  final pulumi.Input<bool?>? materials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arguments': ?arguments,
      'environment': ?environment,
      'materials': ?materials,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arguments: pulumi.decodeOptionalInput(
        map['arguments'],
        pulumi.decodeBool,
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        pulumi.decodeBool,
      ),
      materials: pulumi.decodeOptionalInput(
        map['materials'],
        pulumi.decodeBool,
      ),
    );
  }
}
