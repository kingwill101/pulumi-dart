// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_custom_pages_custom_pages_args_doc}
/// The set of arguments for CustomPages.
/// {@endtemplate}
/// {@macro pulumi_index_custom_pages_custom_pages_args_doc}
class const CustomPagesArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// Custom page type.
  /// Available values: "1000*errors", "500*errors", "basic*challenge", "country*challenge", "ip*block", "managed*challenge", "ratelimit*block", "under*attack", "waf*block", "waf*challenge".
  required final pulumi.Input<String> identifier,

  /// The custom page state.
  /// Available values: "default", "customized".
  required final pulumi.Input<String> state,

  /// The URL associated with the custom page.
  final pulumi.Input<String?>? url,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'identifier': identifier,
      'state': state,
      'url': ?url,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
