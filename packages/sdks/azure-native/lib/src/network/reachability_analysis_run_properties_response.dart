// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'intent_content_response.dart';

/// Represents the Reachability Analysis Run properties.
class const ReachabilityAnalysisRunPropertiesResponse({
  required final pulumi.Input<String> analysisResult,
  final pulumi.Input<String?>? description,
  required final pulumi.Input<String> errorMessage,

  /// Intent information.
  required final pulumi.Input<IntentContentResponse> intentContent,

  /// Id of the intent resource to run analysis on.
  required final pulumi.Input<String> intentId,

  /// Provisioning states of a resource.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysisResult': analysisResult,
      'description': ?description,
      'errorMessage': errorMessage,
      'intentContent':
          pulumi.Input.mapInputValue<
            IntentContentResponse,
            Map<String, dynamic>
          >(intentContent, (value) => value.toMap()),
      'intentId': intentId,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysisResult: pulumi.decodeInput(
        map['analysisResult'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      intentContent: pulumi.decodeObjectInput(
        map['intentContent'],
        IntentContentResponse.fromMap,
      ),
      intentId: pulumi.decodeInput(map['intentId'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
