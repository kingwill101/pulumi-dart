// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Object to hold install script reference.
class const InstallScriptSource({
  /// Install script source URI where the install script file will be fetched from.
  final pulumi.Input<String?>? sourceUri,

  /// Type of the install script.
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sourceUri': ?sourceUri, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceUri: pulumi.decodeOptionalInput(
        map['sourceUri'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
