// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of FSxAuthorizationConfig
class const FSxAuthorizationConfigResponse({
  /// Property credentialsParameter
  final pulumi.Input<String?>? credentialsParameter,

  /// Property domain
  final pulumi.Input<String?>? domain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialsParameter': ?credentialsParameter,
      'domain': ?domain,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialsParameter: pulumi.decodeOptionalInput(
        map['credentialsParameter'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
    );
  }
}
