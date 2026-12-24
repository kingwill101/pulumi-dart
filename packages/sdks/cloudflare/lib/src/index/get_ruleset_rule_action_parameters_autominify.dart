// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRulesetRuleActionParametersAutominify({
  /// Whether to minify CSS files.
  required final pulumi.Input<bool> css,

  /// Whether to minify HTML files.
  required final pulumi.Input<bool> html,

  /// Whether to minify JavaScript files.
  required final pulumi.Input<bool> js,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'css': css, 'html': html, 'js': js};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      css: pulumi.decodeInput(map['css'], pulumi.decodeBool),
      html: pulumi.decodeInput(map['html'], pulumi.decodeBool),
      js: pulumi.decodeInput(map['js'], pulumi.decodeBool),
    );
  }
}
