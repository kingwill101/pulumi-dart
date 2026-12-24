// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_access_custom_page_zero_trust_access_custom_page_args_doc}
/// The set of arguments for ZeroTrustAccessCustomPage.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_access_custom_page_zero_trust_access_custom_page_args_doc}
class const ZeroTrustAccessCustomPageArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Contract version of the page's Liquid template. Present (&gt;= 1) marks a sanitized template; absent or 0 marks a legacy page served verbatim.
  final pulumi.Input<int?>? contractVersion,

  /// Custom page HTML.
  required final pulumi.Input<String> customHtml,

  /// Custom page name.
  required final pulumi.Input<String> name,

  /// Custom page type.
  /// Available values: "identityDenied", "forbidden", "login", "interstitial".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'contractVersion': ?contractVersion,
      'customHtml': customHtml,
      'name': name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      contractVersion: pulumi.decodeOptionalInput(
        map['contractVersion'],
        pulumi.decodeInt,
      ),
      customHtml: pulumi.decodeInput(map['customHtml'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
