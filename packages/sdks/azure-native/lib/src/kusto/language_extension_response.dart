// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The language extension object.
class const LanguageExtensionResponse({
  /// The language extension custom image name.
  final pulumi.Input<String?>? languageExtensionCustomImageName,

  /// The language extension image name.
  final pulumi.Input<String?>? languageExtensionImageName,

  /// The language extension name.
  final pulumi.Input<String?>? languageExtensionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'languageExtensionCustomImageName': ?languageExtensionCustomImageName,
      'languageExtensionImageName': ?languageExtensionImageName,
      'languageExtensionName': ?languageExtensionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      languageExtensionCustomImageName: pulumi.decodeOptionalInput(
        map['languageExtensionCustomImageName'],
        pulumi.decodeString,
      ),
      languageExtensionImageName: pulumi.decodeOptionalInput(
        map['languageExtensionImageName'],
        pulumi.decodeString,
      ),
      languageExtensionName: pulumi.decodeOptionalInput(
        map['languageExtensionName'],
        pulumi.decodeString,
      ),
    );
  }
}
