// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of a lab's support banner
class const LabSupportPropertiesResponse({
  /// Is the lab support banner active/enabled at this time?
  final pulumi.Input<String?>? enabled,

  /// The markdown text (if any) that this lab displays in the UI. If left empty/null, nothing will be shown.
  final pulumi.Input<String?>? markdown,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': ?enabled, 'markdown': ?markdown};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeString),
      markdown: pulumi.decodeOptionalInput(
        map['markdown'],
        pulumi.decodeString,
      ),
    );
  }
}
