// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The number of instances that can be used during this profile.
class const ScaleCapacityResponse({
  /// the number of instances that will be set if metrics are not available for evaluation. The default is only used if the current instance count is lower than the default.
  required final pulumi.Input<String> default_,

  /// the maximum number of instances for the resource. The actual maximum number of instances is limited by the cores that are available in the subscription.
  required final pulumi.Input<String> maximum,

  /// the minimum number of instances for the resource.
  required final pulumi.Input<String> minimum,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'default': default_,
      'maximum': maximum,
      'minimum': minimum,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeInput(map['default'], pulumi.decodeString),
      maximum: pulumi.decodeInput(map['maximum'], pulumi.decodeString),
      minimum: pulumi.decodeInput(map['minimum'], pulumi.decodeString),
    );
  }
}
