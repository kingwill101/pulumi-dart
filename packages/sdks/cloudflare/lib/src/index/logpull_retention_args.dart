// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_logpull_retention_logpull_retention_args_doc}
/// The set of arguments for LogpullRetention.
/// {@endtemplate}
/// {@macro pulumi_index_logpull_retention_logpull_retention_args_doc}
class const LogpullRetentionArgs({
  /// The log retention flag for Logpull API.
  final pulumi.Input<bool?>? flag,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'flag': ?flag, 'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flag: pulumi.decodeOptionalInput(map['flag'], pulumi.decodeBool),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
