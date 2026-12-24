// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listConnectionKeys.
class const ListConnectionKeysResult({
  /// Connection Key
  final String? connectionKey,

  /// Tokens/Claim
  final Map<String, dynamic>? parameterValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionKey': ?connectionKey,
      'parameterValues': ?parameterValues,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionKey: pulumi.decodeOptional(
        map['connectionKey'],
        pulumi.decodeString,
      ),
      parameterValues: pulumi.decodeOptional(
        map['parameterValues'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
    );
  }
}
