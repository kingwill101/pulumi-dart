// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_trigger_build_available_secret_secret_manager.dart';

class const GetTriggerBuildAvailableSecret({
  /// Pairs a secret environment variable with a SecretVersion in Secret Manager.
  required final pulumi.Input<List<GetTriggerBuildAvailableSecretSecretManager>>
  secretManagers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretManagers':
          pulumi.Input.mapInputValue<
            List<GetTriggerBuildAvailableSecretSecretManager>,
            List<Map<String, dynamic>>
          >(
            secretManagers,
            (value) =>
                pulumi.Input.encodeList<
                  GetTriggerBuildAvailableSecretSecretManager,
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
          GetTriggerBuildAvailableSecretSecretManager.fromMap,
        ),
      ),
    );
  }
}
