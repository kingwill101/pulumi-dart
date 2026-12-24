// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyVMWorkloadProtectionPolicySimpleRetention({
  /// The count that is used to count retention duration with duration type `Days`. Possible values are between `7` and `35`.
  required final pulumi.Input<int> count,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(count: pulumi.decodeInput(map['count'], pulumi.decodeInt));
  }
}
