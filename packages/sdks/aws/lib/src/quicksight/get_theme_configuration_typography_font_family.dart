// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetThemeConfigurationTypographyFontFamily({
  /// Font family name.
  required final pulumi.Input<String> fontFamily,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fontFamily': fontFamily};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fontFamily: pulumi.decodeInput(map['fontFamily'], pulumi.decodeString),
    );
  }
}
