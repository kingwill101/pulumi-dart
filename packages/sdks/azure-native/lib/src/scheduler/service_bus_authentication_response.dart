// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceBusAuthenticationResponse({
  /// Gets or sets the SAS key.
  final pulumi.Input<String?>? sasKey,

  /// Gets or sets the SAS key name.
  final pulumi.Input<String?>? sasKeyName,

  /// Gets or sets the authentication type.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sasKey': ?sasKey,
      'sasKeyName': ?sasKeyName,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sasKey: pulumi.decodeOptionalInput(map['sasKey'], pulumi.decodeString),
      sasKeyName: pulumi.decodeOptionalInput(
        map['sasKeyName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
