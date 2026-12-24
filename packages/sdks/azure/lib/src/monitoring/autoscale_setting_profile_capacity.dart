// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutoscaleSettingProfileCapacity({
  /// The number of instances that are available for scaling if metrics are not available for evaluation. The default is only used if the current instance count is lower than the default. Valid values are between `0` and `1000`.
  required final pulumi.Input<int> default_,

  /// The maximum number of instances for this resource. Valid values are between `0` and `1000`.
  ///
  /// &gt; **Note:** The maximum number of instances is also limited by the amount of Cores available in the subscription.
  required final pulumi.Input<int> maximum,

  /// The minimum number of instances for this resource. Valid values are between `0` and `1000`.
  required final pulumi.Input<int> minimum,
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
      default_: pulumi.decodeInput(map['default'], pulumi.decodeInt),
      maximum: pulumi.decodeInput(map['maximum'], pulumi.decodeInt),
      minimum: pulumi.decodeInput(map['minimum'], pulumi.decodeInt),
    );
  }
}
