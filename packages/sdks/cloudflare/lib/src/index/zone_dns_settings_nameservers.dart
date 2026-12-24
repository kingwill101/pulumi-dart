// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZoneDnsSettingsNameservers({
  /// For `type: custom`: Identifier of the account-owned Custom Nameserver Set to use for this zone.
  final pulumi.Input<String?>? nameserverSetId,

  /// For `type: custom.account` or `type: custom.tenant` or `type: custom.zone`: Configured nameserver set number to use for this zone.
  final pulumi.Input<int?>? nsSet,

  /// Nameserver type.
  /// Available values: "cloudflare.standard", "cloudflare.advanced", "custom.account", "custom.tenant", "custom.zone", "custom".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nameserverSetId': ?nameserverSetId,
      'nsSet': ?nsSet,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nameserverSetId: pulumi.decodeOptionalInput(
        map['nameserverSetId'],
        pulumi.decodeString,
      ),
      nsSet: pulumi.decodeOptionalInput(map['nsSet'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
