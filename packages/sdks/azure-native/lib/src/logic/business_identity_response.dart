// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The integration account partner's business identity.
class const BusinessIdentityResponse({
  /// The business identity qualifier e.g. as2identity, ZZ, ZZZ, 31, 32
  required final pulumi.Input<String> qualifier,

  /// The user defined business identity value.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'qualifier': qualifier, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      qualifier: pulumi.decodeInput(map['qualifier'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
