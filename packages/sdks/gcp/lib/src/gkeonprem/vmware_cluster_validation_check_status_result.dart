// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VMwareClusterValidationCheckStatusResult({
  /// (Output)
  /// The category of the validation.
  final pulumi.Input<String?>? category,

  /// A human readable description of this VMware User Cluster.
  final pulumi.Input<String?>? description,

  /// (Output)
  /// Detailed failure information, which might be unformatted.
  final pulumi.Input<String?>? details,

  /// (Output)
  /// Options used for the validation check.
  final pulumi.Input<String?>? options,

  /// (Output)
  /// Machine-readable message indicating details about last transition.
  final pulumi.Input<String?>? reason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'description': ?description,
      'details': ?details,
      'options': ?options,
      'reason': ?reason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      details: pulumi.decodeOptionalInput(map['details'], pulumi.decodeString),
      options: pulumi.decodeOptionalInput(map['options'], pulumi.decodeString),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
    );
  }
}
