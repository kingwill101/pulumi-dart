// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Generates version number based on version number of source image
class const DistributeVersionerSourceResponse({
  /// Version numbering scheme to be used.
  /// Expected value is 'Source'.
  required final pulumi.Input<String> scheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scheme': scheme};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(scheme: pulumi.decodeInput(map['scheme'], pulumi.decodeString));
  }
}
