// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// InMageAzureV2 switch provider blocking error details.
class const InMageAzureV2SwitchProviderBlockingErrorDetailsResponse({
  /// The error code.
  required final pulumi.Input<String> errorCode,

  /// The error message.
  required final pulumi.Input<String> errorMessage,

  /// The error message parameters.
  required final pulumi.Input<Map<String, String>> errorMessageParameters,

  /// The error tags.
  required final pulumi.Input<Map<String, String>> errorTags,

  /// The possible causes.
  required final pulumi.Input<String> possibleCauses,

  /// The recommended action.
  required final pulumi.Input<String> recommendedAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCode': errorCode,
      'errorMessage': errorMessage,
      'errorMessageParameters': errorMessageParameters,
      'errorTags': errorTags,
      'possibleCauses': possibleCauses,
      'recommendedAction': recommendedAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeInput(map['errorCode'], pulumi.decodeString),
      errorMessage: pulumi.decodeInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      errorMessageParameters: pulumi.decodeInput(
        map['errorMessageParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      errorTags: pulumi.decodeInput(
        map['errorTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      possibleCauses: pulumi.decodeInput(
        map['possibleCauses'],
        pulumi.decodeString,
      ),
      recommendedAction: pulumi.decodeInput(
        map['recommendedAction'],
        pulumi.decodeString,
      ),
    );
  }
}
