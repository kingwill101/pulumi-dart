// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_email_routing_settings_email_routing_settings_args_doc}
/// The set of arguments for EmailRoutingSettings.
/// {@endtemplate}
/// {@macro pulumi_index_email_routing_settings_email_routing_settings_args_doc}
class const EmailRoutingSettingsArgs({
  /// Whether subaddressing (plus-addressing) is honored when matching incoming mail against routing rules. When omitted, preserves the existing setting.
  final pulumi.Input<bool?>? supportSubaddress,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'supportSubaddress': ?supportSubaddress,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      supportSubaddress: pulumi.decodeOptionalInput(
        map['supportSubaddress'],
        pulumi.decodeBool,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
