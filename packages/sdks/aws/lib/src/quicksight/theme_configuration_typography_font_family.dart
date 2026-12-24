import 'package:pulumi/pulumi.dart' as pulumi;

class const ThemeConfigurationTypographyFontFamily({
  /// Font family name.
  final pulumi.Input<String?>? fontFamily,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fontFamily': ?fontFamily};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fontFamily: pulumi.decodeOptionalInput(
        map['fontFamily'],
        pulumi.decodeString,
      ),
    );
  }
}
