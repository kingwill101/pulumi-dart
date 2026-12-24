// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOrganizationPolicyBooleanPolicy({
  /// If true, then the Policy is enforced. If false, then any configuration is acceptable.
  required final pulumi.Input<bool> enforced,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enforced': enforced};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enforced: pulumi.decodeInput(map['enforced'], pulumi.decodeBool),
    );
  }
}
