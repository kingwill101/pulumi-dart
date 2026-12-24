// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Images that are exempted from normal checks based on name pattern only.
class const ImageAllowlistResponse({
  /// A disjunction of image patterns to allow. If any of these patterns match, then the image is considered exempted by this allowlist.
  required final pulumi.Input<List<String>> allowPattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowPattern': allowPattern};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowPattern: pulumi.decodeInput(
        map['allowPattern'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
