// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultPolicyConnectionRulesSsh({
  /// Enables using Identity Provider email alias as SSH username.
  required final pulumi.Input<bool> allowEmailAlias,

  /// Contains the Unix usernames that may be used when connecting over SSH.
  required final pulumi.Input<List<String>> usernames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowEmailAlias': allowEmailAlias,
      'usernames': usernames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowEmailAlias: pulumi.decodeInput(
        map['allowEmailAlias'],
        pulumi.decodeBool,
      ),
      usernames: pulumi.decodeInput(
        map['usernames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
