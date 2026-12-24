// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_access_custom_page_get_zero_trust_access_custom_page_args_doc}
/// Arguments for getZeroTrustAccessCustomPage.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_access_custom_page_get_zero_trust_access_custom_page_args_doc}
class const GetZeroTrustAccessCustomPageArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// UUID.
  required final pulumi.Input<String> customPageId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'customPageId': customPageId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      customPageId: pulumi.decodeInput(
        map['customPageId'],
        pulumi.decodeString,
      ),
    );
  }
}
