// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrganizationSecurityPolicyRuleHeaderActionRequestHeadersToAdd({
  /// The name of the header to set.
  final pulumi.Input<String?>? headerName,

  /// The value to set the named header to.
  final pulumi.Input<String?>? headerValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerName': ?headerName,
      'headerValue': ?headerValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerName: pulumi.decodeOptionalInput(
        map['headerName'],
        pulumi.decodeString,
      ),
      headerValue: pulumi.decodeOptionalInput(
        map['headerValue'],
        pulumi.decodeString,
      ),
    );
  }
}
