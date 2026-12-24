// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustGatewayLoggingSettingsByRuleTypeHttp({
  /// Specify whether to log all requests to this service.
  final pulumi.Input<bool?>? logAll,

  /// Specify whether to log only blocking requests to this service.
  final pulumi.Input<bool?>? logBlocks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logAll': ?logAll, 'logBlocks': ?logBlocks};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logAll: pulumi.decodeOptionalInput(map['logAll'], pulumi.decodeBool),
      logBlocks: pulumi.decodeOptionalInput(
        map['logBlocks'],
        pulumi.decodeBool,
      ),
    );
  }
}
