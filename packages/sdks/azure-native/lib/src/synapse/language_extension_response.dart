// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The language extension object.
class const LanguageExtensionResponse({
  /// The language extension name.
  final pulumi.Input<String?>? languageExtensionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'languageExtensionName': ?languageExtensionName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      languageExtensionName: pulumi.decodeOptionalInput(
        map['languageExtensionName'],
        pulumi.decodeString,
      ),
    );
  }
}
