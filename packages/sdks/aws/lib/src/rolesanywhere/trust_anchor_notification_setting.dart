// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrustAnchorNotificationSetting({
  final pulumi.Input<String?>? channel,
  final pulumi.Input<String?>? configuredBy,

  /// Whether or not the Trust Anchor should be enabled.
  final pulumi.Input<bool?>? enabled,
  final pulumi.Input<String?>? event,
  final pulumi.Input<int?>? threshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channel': ?channel,
      'configuredBy': ?configuredBy,
      'enabled': ?enabled,
      'event': ?event,
      'threshold': ?threshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channel: pulumi.decodeOptionalInput(map['channel'], pulumi.decodeString),
      configuredBy: pulumi.decodeOptionalInput(
        map['configuredBy'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      event: pulumi.decodeOptionalInput(map['event'], pulumi.decodeString),
      threshold: pulumi.decodeOptionalInput(map['threshold'], pulumi.decodeInt),
    );
  }
}
