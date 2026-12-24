// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultLandingPageDesign({
  /// The background color of the log in button on the landing page.
  required final pulumi.Input<String> buttonColor,

  /// The color of the text in the log in button on the landing page.
  required final pulumi.Input<String> buttonTextColor,

  /// The URL of the image shown on the landing page.
  required final pulumi.Input<String> imageUrl,

  /// The message shown on the landing page.
  required final pulumi.Input<String> message,

  /// The title shown on the landing page.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buttonColor': buttonColor,
      'buttonTextColor': buttonTextColor,
      'imageUrl': imageUrl,
      'message': message,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buttonColor: pulumi.decodeInput(map['buttonColor'], pulumi.decodeString),
      buttonTextColor: pulumi.decodeInput(
        map['buttonTextColor'],
        pulumi.decodeString,
      ),
      imageUrl: pulumi.decodeInput(map['imageUrl'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
