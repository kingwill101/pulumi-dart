// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionCacheBehaviorSettingsForwardedCookies({
  /// Specific cookies to forward to your distribution's origin.
  final pulumi.Input<List<String>?>? cookiesAllowLists,

  /// Which cookies to forward to the distribution's origin for a cache behavior. Valid values: `all`, `none`, `allow-list`.
  final pulumi.Input<String?>? option,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookiesAllowLists': ?cookiesAllowLists,
      'option': ?option,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cookiesAllowLists: pulumi.decodeOptionalInput(
        map['cookiesAllowLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      option: pulumi.decodeOptionalInput(map['option'], pulumi.decodeString),
    );
  }
}
