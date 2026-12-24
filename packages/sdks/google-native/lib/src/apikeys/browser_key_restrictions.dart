// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The HTTP referrers (websites) that are allowed to use the key.
class const BrowserKeyRestrictions({
  /// A list of regular expressions for the referrer URLs that are allowed to make API calls with this key.
  final pulumi.Input<List<String>?>? allowedReferrers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedReferrers': ?allowedReferrers};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedReferrers: pulumi.decodeOptionalInput(
        map['allowedReferrers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
