// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustOrganizationLoginDesign({
  /// The background color on your login page.
  required final pulumi.Input<String> backgroundColor,

  /// The text at the bottom of your login page.
  required final pulumi.Input<String> footerText,

  /// The text at the top of your login page.
  required final pulumi.Input<String> headerText,

  /// The URL of the logo on your login page.
  required final pulumi.Input<String> logoPath,

  /// The text color on your login page.
  required final pulumi.Input<String> textColor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backgroundColor': backgroundColor,
      'footerText': footerText,
      'headerText': headerText,
      'logoPath': logoPath,
      'textColor': textColor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backgroundColor: pulumi.decodeInput(
        map['backgroundColor'],
        pulumi.decodeString,
      ),
      footerText: pulumi.decodeInput(map['footerText'], pulumi.decodeString),
      headerText: pulumi.decodeInput(map['headerText'], pulumi.decodeString),
      logoPath: pulumi.decodeInput(map['logoPath'], pulumi.decodeString),
      textColor: pulumi.decodeInput(map['textColor'], pulumi.decodeString),
    );
  }
}
