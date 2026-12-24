// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CacheFromRegistry({
  /// Fully qualified name of the cache image to import.
  required final pulumi.Input<String> ref,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ref': ref};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(ref: pulumi.decodeInput(map['ref'], pulumi.decodeString));
  }
}
