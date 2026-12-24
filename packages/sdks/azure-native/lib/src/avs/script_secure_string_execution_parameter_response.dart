// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// a plain text value execution parameter
class const ScriptSecureStringExecutionParameterResponse({
  /// The parameter name
  required final pulumi.Input<String> name,

  /// A secure value for the passed parameter, not to be stored in logs
  final pulumi.Input<String?>? secureValue,

  /// script execution parameter type
  /// Expected value is 'SecureValue'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'secureValue': ?secureValue,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secureValue: pulumi.decodeOptionalInput(
        map['secureValue'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
