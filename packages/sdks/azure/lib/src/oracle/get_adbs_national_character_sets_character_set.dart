// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAdbsNationalCharacterSetsCharacterSet({
  /// A valid Oracle national character set.
  required final pulumi.Input<String> characterSet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'characterSet': characterSet};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      characterSet: pulumi.decodeInput(
        map['characterSet'],
        pulumi.decodeString,
      ),
    );
  }
}
