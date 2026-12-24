// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailLocalizedMessage({
  /// (Output)
  /// The locale used following the specification defined at https://www.rfc-editor.org/rfc/bcp/bcp47.txt. Examples are: "en-US", "fr-CH", "es-MX"
  final pulumi.Input<String?>? locale,

  /// (Output)
  /// The localized error message in the above locale.
  final pulumi.Input<String?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'locale': ?locale, 'message': ?message};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locale: pulumi.decodeOptionalInput(map['locale'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
    );
  }
}
