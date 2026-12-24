// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'call_rate_limit_response.dart';

/// Properties of Cognitive Services account deployment model.
class const DeploymentModelResponse({
  /// The call rate limit Cognitive Services account.
  required final pulumi.Input<CallRateLimitResponse> callRateLimit,

  /// Deployment model format.
  final pulumi.Input<String?>? format,

  /// Deployment model name.
  final pulumi.Input<String?>? name,

  /// Deployment model publisher.
  final pulumi.Input<String?>? publisher,

  /// Optional. Deployment model source ARM resource ID.
  final pulumi.Input<String?>? source,

  /// Optional. Source of the model, another Microsoft.CognitiveServices accounts ARM resource ID.
  final pulumi.Input<String?>? sourceAccount,

  /// Optional. Deployment model version. If version is not specified, a default version will be assigned. The default version is different for different models and might change when there is new version available for a model. Default version for a model could be found from list models API.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'callRateLimit':
          pulumi.Input.mapInputValue<
            CallRateLimitResponse,
            Map<String, dynamic>
          >(callRateLimit, (value) => value.toMap()),
      'format': ?format,
      'name': ?name,
      'publisher': ?publisher,
      'source': ?source,
      'sourceAccount': ?sourceAccount,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      callRateLimit: pulumi.decodeObjectInput(
        map['callRateLimit'],
        CallRateLimitResponse.fromMap,
      ),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      sourceAccount: pulumi.decodeOptionalInput(
        map['sourceAccount'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
