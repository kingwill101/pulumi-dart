// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetR2BucketLifecycleRuleConditions({
  /// Transitions will only apply to objects/uploads in the bucket that start with the given prefix, an empty prefix can be provided to scope rule to all objects/uploads.
  required final pulumi.Input<String> prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'prefix': prefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString));
  }
}
