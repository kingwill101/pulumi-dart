// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_code_interpreter_certificate_location_secrets_manager.dart';

class const AgentcoreCodeInterpreterCertificateLocation({
  /// AWS Secrets Manager location of the certificate. See `secretsManager` below.
  final pulumi.Input<
    AgentcoreCodeInterpreterCertificateLocationSecretsManager?
  >?
  secretsManager,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretsManager':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreCodeInterpreterCertificateLocationSecretsManager,
            Map<String, dynamic>
          >(secretsManager, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretsManager: pulumi.decodeOptionalObjectInput(
        map['secretsManager'],
        AgentcoreCodeInterpreterCertificateLocationSecretsManager.fromMap,
      ),
    );
  }
}
