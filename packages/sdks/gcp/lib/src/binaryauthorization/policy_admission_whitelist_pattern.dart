// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyAdmissionWhitelistPattern({
  /// An image name pattern to whitelist, in the form
  /// `registry/path/to/image`. This supports a trailing * as a
  /// wildcard, but this is allowed only in text after the registry/
  /// part.
  required final pulumi.Input<String> namePattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'namePattern': namePattern};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namePattern: pulumi.decodeInput(map['namePattern'], pulumi.decodeString),
    );
  }
}
