// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A class that contains the optimized auto scale definition.
class const OptimizedAutoscaleResponse({
  /// A boolean value that indicate if the optimized autoscale feature is enabled or not.
  required final pulumi.Input<bool> isEnabled,

  /// Maximum allowed instances count.
  required final pulumi.Input<int> maximum,

  /// Minimum allowed instances count.
  required final pulumi.Input<int> minimum,

  /// The version of the template defined, for instance 1.
  required final pulumi.Input<int> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isEnabled': isEnabled,
      'maximum': maximum,
      'minimum': minimum,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      maximum: pulumi.decodeInput(map['maximum'], pulumi.decodeInt),
      minimum: pulumi.decodeInput(map['minimum'], pulumi.decodeInt),
      version: pulumi.decodeInput(map['version'], pulumi.decodeInt),
    );
  }
}
