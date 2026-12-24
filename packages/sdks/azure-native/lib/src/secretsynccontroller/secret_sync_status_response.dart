// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_sync_condition_response.dart';

/// SecretSyncStatus defines the observed state of the secret synchronization process.
class const SecretSyncStatusResponse({
  /// Conditions represent the status of the secret create and update processes. The status can be True, False, or Unknown with various reasons and messages explaining the state. Examples of reasons include CreateSucceeded, ProviderError, InvalidClusterSecretLabelError, InvalidClusterSecretAnnotationError, UnknownError, ValidatingAdmissionPolicyCheckFailed, UserInputValidationFailed, ControllerSpcError, ControllerInternalError, NoValueChange, and ValueChangeOrForceUpdateDetected.
  required final pulumi.Input<List<SecretSyncConditionResponse>> conditions,

  /// LastSuccessfulSyncTime represents the last time the secret was retrieved from the Provider and updated.
  required final pulumi.Input<String> lastSuccessfulSyncTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          pulumi.Input.mapInputValue<
            List<SecretSyncConditionResponse>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  SecretSyncConditionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastSuccessfulSyncTime': lastSuccessfulSyncTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, SecretSyncConditionResponse.fromMap),
      ),
      lastSuccessfulSyncTime: pulumi.decodeInput(
        map['lastSuccessfulSyncTime'],
        pulumi.decodeString,
      ),
    );
  }
}
