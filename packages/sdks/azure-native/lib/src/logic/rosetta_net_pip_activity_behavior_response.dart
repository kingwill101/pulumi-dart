// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The integration account RosettaNet ProcessConfiguration activity behavior.
class const RosettaNetPipActivityBehaviorResponse({
  /// The value indicating whether the RosettaNet PIP is used for a single action.
  required final pulumi.Input<String> actionType,

  /// The value indicating whether authorization is required.
  required final pulumi.Input<bool> isAuthorizationRequired,

  /// The value indicating whether secured transport is required.
  required final pulumi.Input<bool> isSecuredTransportRequired,

  /// The value indicating whether non-repudiation is for origin and content.
  required final pulumi.Input<bool> nonRepudiationOfOriginAndContent,

  /// The persistent confidentiality encryption scope.
  required final pulumi.Input<String> persistentConfidentialityScope,

  /// The value indicating whether the RosettaNet PIP communication is synchronous.
  required final pulumi.Input<String> responseType,

  /// The value indicating retry count.
  required final pulumi.Input<int> retryCount,

  /// The time to perform in seconds.
  required final pulumi.Input<int> timeToPerformInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': actionType,
      'isAuthorizationRequired': isAuthorizationRequired,
      'isSecuredTransportRequired': isSecuredTransportRequired,
      'nonRepudiationOfOriginAndContent': nonRepudiationOfOriginAndContent,
      'persistentConfidentialityScope': persistentConfidentialityScope,
      'responseType': responseType,
      'retryCount': retryCount,
      'timeToPerformInSeconds': timeToPerformInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
      isAuthorizationRequired: pulumi.decodeInput(
        map['isAuthorizationRequired'],
        pulumi.decodeBool,
      ),
      isSecuredTransportRequired: pulumi.decodeInput(
        map['isSecuredTransportRequired'],
        pulumi.decodeBool,
      ),
      nonRepudiationOfOriginAndContent: pulumi.decodeInput(
        map['nonRepudiationOfOriginAndContent'],
        pulumi.decodeBool,
      ),
      persistentConfidentialityScope: pulumi.decodeInput(
        map['persistentConfidentialityScope'],
        pulumi.decodeString,
      ),
      responseType: pulumi.decodeInput(
        map['responseType'],
        pulumi.decodeString,
      ),
      retryCount: pulumi.decodeInput(map['retryCount'], pulumi.decodeInt),
      timeToPerformInSeconds: pulumi.decodeInput(
        map['timeToPerformInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
