// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_response.dart';

/// Result data returned by listKeyByAutomationAccount.
class const ListKeyByAutomationAccountResult({
  /// Lists the automation keys.
  final List<KeyResponse>? keys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keys': ?switch (keys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<KeyResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keys: pulumi.decodeOptional(
        map['keys'],
        (value) => pulumi.decodeObjectList(value, KeyResponse.fromMap),
      ),
    );
  }
}
