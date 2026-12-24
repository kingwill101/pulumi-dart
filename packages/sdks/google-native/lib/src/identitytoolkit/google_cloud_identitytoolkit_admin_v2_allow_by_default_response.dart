// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a policy of allowing every region by default and adding disallowed regions to a disallow list.
class const GoogleCloudIdentitytoolkitAdminV2AllowByDefaultResponse({
  /// Two letter unicode region codes to disallow as defined by https://cldr.unicode.org/ The full list of these region codes is here: https://github.com/unicode-cldr/cldr-localenames-full/blob/master/main/en/territories.json
  required final pulumi.Input<List<String>> disallowedRegions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disallowedRegions': disallowedRegions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disallowedRegions: pulumi.decodeInput(
        map['disallowedRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
