// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_build_available_secrets_secret_manager.dart';

class const TriggerBuildAvailableSecrets({
  /// Pairs a secret environment variable with a SecretVersion in Secret Manager.
  /// Structure is documented below.
  required final pulumi.Input<List<TriggerBuildAvailableSecretsSecretManager>>
  secretManagers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretManagers':
          pulumi.Input.mapInputValue<
            List<TriggerBuildAvailableSecretsSecretManager>,
            List<Map<String, dynamic>>
          >(
            secretManagers,
            (value) =>
                pulumi.Input.encodeList<
                  TriggerBuildAvailableSecretsSecretManager,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretManagers: pulumi.decodeInput(
        map['secretManagers'],
        (value) => pulumi.decodeObjectList(
          value,
          TriggerBuildAvailableSecretsSecretManager.fromMap,
        ),
      ),
    );
  }
}
