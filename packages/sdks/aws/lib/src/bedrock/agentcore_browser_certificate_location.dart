// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_browser_certificate_location_secrets_manager.dart';

class const AgentcoreBrowserCertificateLocation({
  /// AWS Secrets Manager location of the certificate. See `secretsManager` below.
  final pulumi.Input<AgentcoreBrowserCertificateLocationSecretsManager?>?
  secretsManager,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretsManager':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreBrowserCertificateLocationSecretsManager,
            Map<String, dynamic>
          >(secretsManager, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretsManager: pulumi.decodeOptionalObjectInput(
        map['secretsManager'],
        AgentcoreBrowserCertificateLocationSecretsManager.fromMap,
      ),
    );
  }
}
