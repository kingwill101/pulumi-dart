// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_custom_pages_result_warning.dart';

class const GetZeroTrustAccessCustomPagesResult({
  /// Contract version of the page's Liquid template. Present (&gt;= 1) marks a sanitized template; absent or 0 marks a legacy page served verbatim.
  required final pulumi.Input<int> contractVersion,

  /// UUID.
  required final pulumi.Input<String> id,

  /// Custom page name.
  required final pulumi.Input<String> name,

  /// Custom page type.
  /// Available values: "identityDenied", "forbidden", "login", "interstitial".
  required final pulumi.Input<String> type,

  /// UUID.
  required final pulumi.Input<String> uid,

  /// Advisory validation findings returned when creating or updating a template. Omitted when empty.
  required final pulumi.Input<List<GetZeroTrustAccessCustomPagesResultWarning>>
  warnings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contractVersion': contractVersion,
      'id': id,
      'name': name,
      'type': type,
      'uid': uid,
      'warnings':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessCustomPagesResultWarning>,
            List<Map<String, dynamic>>
          >(
            warnings,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessCustomPagesResultWarning,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contractVersion: pulumi.decodeInput(
        map['contractVersion'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeString),
      warnings: pulumi.decodeInput(
        map['warnings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessCustomPagesResultWarning.fromMap,
        ),
      ),
    );
  }
}
