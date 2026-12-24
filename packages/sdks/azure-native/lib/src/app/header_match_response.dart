// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Conditions required to match a header
class const HeaderMatchResponse({
  /// Exact value of the header
  final pulumi.Input<String?>? exactMatch,

  /// Name of the header
  final pulumi.Input<String?>? header,

  /// Prefix value of the header
  final pulumi.Input<String?>? prefixMatch,

  /// Regex value of the header
  final pulumi.Input<String?>? regexMatch,

  /// Suffix value of the header
  final pulumi.Input<String?>? suffixMatch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exactMatch': ?exactMatch,
      'header': ?header,
      'prefixMatch': ?prefixMatch,
      'regexMatch': ?regexMatch,
      'suffixMatch': ?suffixMatch,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exactMatch: pulumi.decodeOptionalInput(
        map['exactMatch'],
        pulumi.decodeString,
      ),
      header: pulumi.decodeOptionalInput(map['header'], pulumi.decodeString),
      prefixMatch: pulumi.decodeOptionalInput(
        map['prefixMatch'],
        pulumi.decodeString,
      ),
      regexMatch: pulumi.decodeOptionalInput(
        map['regexMatch'],
        pulumi.decodeString,
      ),
      suffixMatch: pulumi.decodeOptionalInput(
        map['suffixMatch'],
        pulumi.decodeString,
      ),
    );
  }
}
