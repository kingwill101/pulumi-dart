// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PluginDocumentation({
  /// The uri of the externally hosted documentation.
  final pulumi.Input<String?>? externalUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'externalUri': ?externalUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalUri: pulumi.decodeOptionalInput(
        map['externalUri'],
        pulumi.decodeString,
      ),
    );
  }
}
