// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustOrganizationCustomPages({
  /// The uid of the custom page to use when a user is denied access after failing a non-identity rule.
  final pulumi.Input<String?>? forbidden,

  /// The uid of the custom page to use when a user is denied access.
  final pulumi.Input<String?>? identityDenied,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forbidden': ?forbidden,
      'identityDenied': ?identityDenied,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forbidden: pulumi.decodeOptionalInput(
        map['forbidden'],
        pulumi.decodeString,
      ),
      identityDenied: pulumi.decodeOptionalInput(
        map['identityDenied'],
        pulumi.decodeString,
      ),
    );
  }
}
