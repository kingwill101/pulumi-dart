// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KeystoresAliasesSelfSignedCertSubjectAlternativeDnsNames({
  /// Subject Alternative Name
  final pulumi.Input<String?>? subjectAlternativeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subjectAlternativeName': ?subjectAlternativeName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subjectAlternativeName: pulumi.decodeOptionalInput(
        map['subjectAlternativeName'],
        pulumi.decodeString,
      ),
    );
  }
}
