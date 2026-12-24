// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a policy of only allowing regions by explicitly adding them to an allowlist.
class const GoogleCloudIdentitytoolkitAdminV2AllowlistOnlyResponse({
  /// Two letter unicode region codes to allow as defined by https://cldr.unicode.org/ The full list of these region codes is here: https://github.com/unicode-cldr/cldr-localenames-full/blob/master/main/en/territories.json
  required final pulumi.Input<List<String>> allowedRegions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedRegions': allowedRegions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedRegions: pulumi.decodeInput(
        map['allowedRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
