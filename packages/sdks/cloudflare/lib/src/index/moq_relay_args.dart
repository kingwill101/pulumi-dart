// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'moq_relay_config.dart';

/// {@template pulumi_index_moq_relay_moq_relay_args_doc}
/// The set of arguments for MoqRelay.
/// {@endtemplate}
/// {@macro pulumi_index_moq_relay_moq_relay_args_doc}
class const MoqRelayArgs({
  /// Cloudflare account identifier.
  required final pulumi.Input<String> accountId,

  /// upstreams and lingeringSubscribe are mutually exclusive.
  final pulumi.Input<MoqRelayConfig?>? config,

  /// Human-readable name for the relay.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            MoqRelayConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        MoqRelayConfig.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
