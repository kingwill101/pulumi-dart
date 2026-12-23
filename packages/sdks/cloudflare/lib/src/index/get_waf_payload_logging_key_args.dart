// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_waf_payload_logging_key_get_waf_payload_logging_key_args_doc}
/// Arguments for getWafPayloadLoggingKey.
/// {@endtemplate}
/// {@macro pulumi_index_get_waf_payload_logging_key_get_waf_payload_logging_key_args_doc}
class GetWafPayloadLoggingKeyArgs {
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId;
  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId;

  /// Creates a new [GetWafPayloadLoggingKeyArgs].
  /// [accountId] The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  /// [zoneId] The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  const GetWafPayloadLoggingKeyArgs({
    this.accountId,
    this.zoneId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'zoneId': ?zoneId,
    };
  }

  factory GetWafPayloadLoggingKeyArgs.fromMap(Map<String, dynamic> map) {
    return GetWafPayloadLoggingKeyArgs(
      accountId: (() { final guardedValue = map['accountId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      zoneId: (() { final guardedValue = map['zoneId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
