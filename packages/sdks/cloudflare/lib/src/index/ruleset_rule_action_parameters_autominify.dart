// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RulesetRuleActionParametersAutominify({
  /// Whether to minify CSS files.
  final pulumi.Input<bool?>? css,

  /// Whether to minify HTML files.
  final pulumi.Input<bool?>? html,

  /// Whether to minify JavaScript files.
  final pulumi.Input<bool?>? js,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'css': ?css, 'html': ?html, 'js': ?js};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      css: pulumi.decodeOptionalInput(map['css'], pulumi.decodeBool),
      html: pulumi.decodeOptionalInput(map['html'], pulumi.decodeBool),
      js: pulumi.decodeOptionalInput(map['js'], pulumi.decodeBool),
    );
  }
}
