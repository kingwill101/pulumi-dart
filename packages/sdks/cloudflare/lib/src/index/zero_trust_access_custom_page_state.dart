// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_custom_page_warning.dart';

/// Input properties used for looking up and filtering ZeroTrustAccessCustomPage resources.
class const ZeroTrustAccessCustomPageState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Contract version of the page's Liquid template. Present (&gt;= 1) marks a sanitized template; absent or 0 marks a legacy page served verbatim.
  final pulumi.Input<int?>? contractVersion,

  /// Custom page HTML.
  final pulumi.Input<String?>? customHtml,

  /// Custom page name.
  final pulumi.Input<String?>? name,

  /// Custom page type.
  /// Available values: "identityDenied", "forbidden", "login", "interstitial".
  final pulumi.Input<String?>? type,

  /// UUID.
  final pulumi.Input<String?>? uid,

  /// Advisory validation findings returned when creating or updating a template. Omitted when empty.
  final pulumi.Input<List<ZeroTrustAccessCustomPageWarning>?>? warnings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'contractVersion': ?contractVersion,
      'customHtml': ?customHtml,
      'name': ?name,
      'type': ?type,
      'uid': ?uid,
      'warnings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessCustomPageWarning>,
            List<Map<String, dynamic>>
          >(
            warnings,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessCustomPageWarning,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      contractVersion: pulumi.decodeOptionalInput(
        map['contractVersion'],
        pulumi.decodeInt,
      ),
      customHtml: pulumi.decodeOptionalInput(
        map['customHtml'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      warnings: pulumi.decodeOptionalInput(
        map['warnings'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessCustomPageWarning.fromMap,
        ),
      ),
    );
  }
}
