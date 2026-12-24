// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_page_shield_cookies_get_page_shield_cookies_args_doc}
/// Arguments for getPageShieldCookies.
/// {@endtemplate}
/// {@macro pulumi_index_get_page_shield_cookies_get_page_shield_cookies_args_doc}
class const GetPageShieldCookiesArgs({
  /// Identifier
  required final pulumi.Input<String> cookieId,

  /// Identifier
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cookieId': cookieId, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cookieId: pulumi.decodeInput(map['cookieId'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
