// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDeploymentWebApplicationFirewallStatusComponentVersion({
  required final pulumi.Input<String> wafEngineVersion,
  required final pulumi.Input<String> wafNginxVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'wafEngineVersion': wafEngineVersion,
      'wafNginxVersion': wafNginxVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      wafEngineVersion: pulumi.decodeInput(
        map['wafEngineVersion'],
        pulumi.decodeString,
      ),
      wafNginxVersion: pulumi.decodeInput(
        map['wafNginxVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
