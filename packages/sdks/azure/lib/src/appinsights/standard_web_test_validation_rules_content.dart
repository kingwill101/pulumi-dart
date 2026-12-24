// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StandardWebTestValidationRulesContent({
  /// A string value containing the content to match on.
  required final pulumi.Input<String> contentMatch,

  /// Ignore the casing in the `contentMatch` value.
  final pulumi.Input<bool?>? ignoreCase,

  /// If the content of `contentMatch` is found, pass the test. If set to `false`, the WebTest is failing if the content of `contentMatch` is found.
  final pulumi.Input<bool?>? passIfTextFound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentMatch': contentMatch,
      'ignoreCase': ?ignoreCase,
      'passIfTextFound': ?passIfTextFound,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentMatch: pulumi.decodeInput(
        map['contentMatch'],
        pulumi.decodeString,
      ),
      ignoreCase: pulumi.decodeOptionalInput(
        map['ignoreCase'],
        pulumi.decodeBool,
      ),
      passIfTextFound: pulumi.decodeOptionalInput(
        map['passIfTextFound'],
        pulumi.decodeBool,
      ),
    );
  }
}
