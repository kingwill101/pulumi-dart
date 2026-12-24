// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustOrganizationLoginDesign({
  /// The background color on your login page.
  final pulumi.Input<String?>? backgroundColor,

  /// The text at the bottom of your login page.
  final pulumi.Input<String?>? footerText,

  /// The text at the top of your login page.
  final pulumi.Input<String?>? headerText,

  /// The URL of the logo on your login page.
  final pulumi.Input<String?>? logoPath,

  /// The text color on your login page.
  final pulumi.Input<String?>? textColor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backgroundColor': ?backgroundColor,
      'footerText': ?footerText,
      'headerText': ?headerText,
      'logoPath': ?logoPath,
      'textColor': ?textColor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backgroundColor: pulumi.decodeOptionalInput(
        map['backgroundColor'],
        pulumi.decodeString,
      ),
      footerText: pulumi.decodeOptionalInput(
        map['footerText'],
        pulumi.decodeString,
      ),
      headerText: pulumi.decodeOptionalInput(
        map['headerText'],
        pulumi.decodeString,
      ),
      logoPath: pulumi.decodeOptionalInput(
        map['logoPath'],
        pulumi.decodeString,
      ),
      textColor: pulumi.decodeOptionalInput(
        map['textColor'],
        pulumi.decodeString,
      ),
    );
  }
}
