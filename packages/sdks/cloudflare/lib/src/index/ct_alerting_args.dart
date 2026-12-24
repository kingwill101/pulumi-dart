// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_ct_alerting_ct_alerting_args_doc}
/// The set of arguments for CtAlerting.
/// {@endtemplate}
/// {@macro pulumi_index_ct_alerting_ct_alerting_args_doc}
class const CtAlertingArgs({
  /// Email addresses that receive CT alert notifications for the zone. A maximum of 100 addresses may be configured. Each address must be a valid RFC 5322 email address and must not contain a comma. Omitted from responses when no addresses are configured.
  final pulumi.Input<List<String>?>? emails,

  /// Whether CT alerting is enabled for the zone.
  required final pulumi.Input<bool> enabled,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emails': ?emails,
      'enabled': enabled,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emails: pulumi.decodeOptionalInput(
        map['emails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
