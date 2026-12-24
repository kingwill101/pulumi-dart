// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustDlpCustomProfileEntryPattern({
  required final pulumi.Input<String> regex,

  /// Available values: "luhn".
  final pulumi.Input<String?>? validation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'regex': regex, 'validation': ?validation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regex: pulumi.decodeInput(map['regex'], pulumi.decodeString),
      validation: pulumi.decodeOptionalInput(
        map['validation'],
        pulumi.decodeString,
      ),
    );
  }
}
