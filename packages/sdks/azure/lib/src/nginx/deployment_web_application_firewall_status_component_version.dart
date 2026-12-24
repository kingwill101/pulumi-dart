// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeploymentWebApplicationFirewallStatusComponentVersion({
  /// The version of the WAF Engine.
  final pulumi.Input<String?>? wafEngineVersion,

  /// The version of the WAF Nginx module.
  final pulumi.Input<String?>? wafNginxVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'wafEngineVersion': ?wafEngineVersion,
      'wafNginxVersion': ?wafNginxVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      wafEngineVersion: pulumi.decodeOptionalInput(
        map['wafEngineVersion'],
        pulumi.decodeString,
      ),
      wafNginxVersion: pulumi.decodeOptionalInput(
        map['wafNginxVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
