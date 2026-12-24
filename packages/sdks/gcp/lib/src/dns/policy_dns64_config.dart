// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_dns64_config_scope.dart';

class const PolicyDns64Config({
  /// The scope to which DNS64 config will be applied to.
  required final pulumi.Input<PolicyDns64ConfigScope> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scope':
          pulumi.Input.mapInputValue<
            PolicyDns64ConfigScope,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scope: pulumi.decodeObjectInput(
        map['scope'],
        PolicyDns64ConfigScope.fromMap,
      ),
    );
  }
}
