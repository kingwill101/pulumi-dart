// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rosetta_net_action_type.dart';
import 'rosetta_net_pip_confidentiality_scope.dart';
import 'rosetta_net_response_type.dart';

/// The integration account RosettaNet ProcessConfiguration activity behavior.
class const RosettaNetPipActivityBehavior({
  /// The value indicating whether the RosettaNet PIP is used for a single action.
  required final pulumi.Input<RosettaNetActionType> actionType,

  /// The value indicating whether authorization is required.
  required final pulumi.Input<bool> isAuthorizationRequired,

  /// The value indicating whether secured transport is required.
  required final pulumi.Input<bool> isSecuredTransportRequired,

  /// The value indicating whether non-repudiation is for origin and content.
  required final pulumi.Input<bool> nonRepudiationOfOriginAndContent,

  /// The persistent confidentiality encryption scope.
  required final pulumi.Input<RosettaNetPipConfidentialityScope>
  persistentConfidentialityScope,

  /// The value indicating whether the RosettaNet PIP communication is synchronous.
  required final pulumi.Input<RosettaNetResponseType> responseType,

  /// The value indicating retry count.
  required final pulumi.Input<int> retryCount,

  /// The time to perform in seconds.
  required final pulumi.Input<int> timeToPerformInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': pulumi.Input.mapInputValue<RosettaNetActionType, String>(
        actionType,
        (value) => value.wireValue,
      ),
      'isAuthorizationRequired': isAuthorizationRequired,
      'isSecuredTransportRequired': isSecuredTransportRequired,
      'nonRepudiationOfOriginAndContent': nonRepudiationOfOriginAndContent,
      'persistentConfidentialityScope':
          pulumi.Input.mapInputValue<RosettaNetPipConfidentialityScope, String>(
            persistentConfidentialityScope,
            (value) => value.wireValue,
          ),
      'responseType':
          pulumi.Input.mapInputValue<RosettaNetResponseType, String>(
            responseType,
            (value) => value.wireValue,
          ),
      'retryCount': retryCount,
      'timeToPerformInSeconds': timeToPerformInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeEnumInput(
        map['actionType'],
        RosettaNetActionType.fromValue,
      ),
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
      persistentConfidentialityScope: pulumi.decodeEnumInput(
        map['persistentConfidentialityScope'],
        RosettaNetPipConfidentialityScope.fromValue,
      ),
      responseType: pulumi.decodeEnumInput(
        map['responseType'],
        RosettaNetResponseType.fromValue,
      ),
      retryCount: pulumi.decodeInput(map['retryCount'], pulumi.decodeInt),
      timeToPerformInSeconds: pulumi.decodeInput(
        map['timeToPerformInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
