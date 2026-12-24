// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigSignInPhoneNumber({
  /// Whether phone number auth is enabled for the project or not.
  required final pulumi.Input<bool> enabled,

  /// A map of &lt;test phone number, fake code&gt; that can be used for phone auth testing.
  final pulumi.Input<Map<String, String>?>? testPhoneNumbers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'testPhoneNumbers': ?testPhoneNumbers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      testPhoneNumbers: pulumi.decodeOptionalInput(
        map['testPhoneNumbers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
