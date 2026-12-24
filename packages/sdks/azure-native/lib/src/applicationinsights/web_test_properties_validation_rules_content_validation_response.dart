// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The collection of content validation properties
class const WebTestPropertiesValidationRulesContentValidationResponse({
  /// Content to look for in the return of the WebTest.  Must not be null or empty.
  final pulumi.Input<String?>? contentMatch,

  /// When set, this value makes the ContentMatch validation case insensitive.
  final pulumi.Input<bool?>? ignoreCase,

  /// When true, validation will pass if there is a match for the ContentMatch string.  If false, validation will fail if there is a match
  final pulumi.Input<bool?>? passIfTextFound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentMatch': ?contentMatch,
      'ignoreCase': ?ignoreCase,
      'passIfTextFound': ?passIfTextFound,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentMatch: pulumi.decodeOptionalInput(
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
