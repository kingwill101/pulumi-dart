// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_moq_relay_filter.dart';

/// {@template pulumi_index_get_moq_relay_get_moq_relay_args_doc}
/// Arguments for getMoqRelay.
/// {@endtemplate}
/// {@macro pulumi_index_get_moq_relay_get_moq_relay_args_doc}
class const GetMoqRelayArgs({
  /// Cloudflare account identifier.
  required final pulumi.Input<String> accountId,
  final pulumi.Input<GetMoqRelayFilter?>? filter,
  final pulumi.Input<String?>? relayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetMoqRelayFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'relayId': ?relayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetMoqRelayFilter.fromMap,
      ),
      relayId: pulumi.decodeOptionalInput(map['relayId'], pulumi.decodeString),
    );
  }
}
