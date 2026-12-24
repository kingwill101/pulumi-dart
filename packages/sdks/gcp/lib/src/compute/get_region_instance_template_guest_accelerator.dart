// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionInstanceTemplateGuestAccelerator({
  /// The number of the guest accelerator cards exposed to this instance.
  required final pulumi.Input<int> count,

  /// The accelerator type resource to expose to this instance. E.g. `nvidia-tesla-k80`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
