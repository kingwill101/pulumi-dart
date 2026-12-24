// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inner_health_error_response.dart';

/// Health Error.
class const HealthErrorResponse({
  /// Error creation time (UTC).
  final pulumi.Input<String?>? creationTimeUtc,

  /// Value indicating whether the health error is customer resolvable.
  final pulumi.Input<String?>? customerResolvability,

  /// ID of the entity.
  final pulumi.Input<String?>? entityId,

  /// Category of error.
  final pulumi.Input<String?>? errorCategory,

  /// Error code.
  final pulumi.Input<String?>? errorCode,

  /// The health error unique id.
  final pulumi.Input<String?>? errorId,

  /// Level of error.
  final pulumi.Input<String?>? errorLevel,

  /// Error message.
  final pulumi.Input<String?>? errorMessage,

  /// Source of error.
  final pulumi.Input<String?>? errorSource,

  /// Type of error.
  final pulumi.Input<String?>? errorType,

  /// The inner health errors. HealthError having a list of HealthError as child errors is problematic. InnerHealthError is used because this will prevent an infinite loop of structures when Hydra tries to auto-generate the contract. We are exposing the related health errors as inner health errors and all API consumers can utilize this in the same fashion as Exception -&gt; InnerException.
  final pulumi.Input<List<InnerHealthErrorResponse>?>? innerHealthErrors,

  /// Possible causes of error.
  final pulumi.Input<String?>? possibleCauses,

  /// Recommended action to resolve error.
  final pulumi.Input<String?>? recommendedAction,

  /// DRA error message.
  final pulumi.Input<String?>? recoveryProviderErrorMessage,

  /// Summary message of the entity.
  final pulumi.Input<String?>? summaryMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTimeUtc': ?creationTimeUtc,
      'customerResolvability': ?customerResolvability,
      'entityId': ?entityId,
      'errorCategory': ?errorCategory,
      'errorCode': ?errorCode,
      'errorId': ?errorId,
      'errorLevel': ?errorLevel,
      'errorMessage': ?errorMessage,
      'errorSource': ?errorSource,
      'errorType': ?errorType,
      'innerHealthErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<InnerHealthErrorResponse>,
            List<Map<String, dynamic>>
          >(
            innerHealthErrors,
            (value) =>
                pulumi.Input.encodeList<
                  InnerHealthErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'possibleCauses': ?possibleCauses,
      'recommendedAction': ?recommendedAction,
      'recoveryProviderErrorMessage': ?recoveryProviderErrorMessage,
      'summaryMessage': ?summaryMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTimeUtc: pulumi.decodeOptionalInput(
        map['creationTimeUtc'],
        pulumi.decodeString,
      ),
      customerResolvability: pulumi.decodeOptionalInput(
        map['customerResolvability'],
        pulumi.decodeString,
      ),
      entityId: pulumi.decodeOptionalInput(
        map['entityId'],
        pulumi.decodeString,
      ),
      errorCategory: pulumi.decodeOptionalInput(
        map['errorCategory'],
        pulumi.decodeString,
      ),
      errorCode: pulumi.decodeOptionalInput(
        map['errorCode'],
        pulumi.decodeString,
      ),
      errorId: pulumi.decodeOptionalInput(map['errorId'], pulumi.decodeString),
      errorLevel: pulumi.decodeOptionalInput(
        map['errorLevel'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      errorSource: pulumi.decodeOptionalInput(
        map['errorSource'],
        pulumi.decodeString,
      ),
      errorType: pulumi.decodeOptionalInput(
        map['errorType'],
        pulumi.decodeString,
      ),
      innerHealthErrors: pulumi.decodeOptionalInput(
        map['innerHealthErrors'],
        (value) =>
            pulumi.decodeObjectList(value, InnerHealthErrorResponse.fromMap),
      ),
      possibleCauses: pulumi.decodeOptionalInput(
        map['possibleCauses'],
        pulumi.decodeString,
      ),
      recommendedAction: pulumi.decodeOptionalInput(
        map['recommendedAction'],
        pulumi.decodeString,
      ),
      recoveryProviderErrorMessage: pulumi.decodeOptionalInput(
        map['recoveryProviderErrorMessage'],
        pulumi.decodeString,
      ),
      summaryMessage: pulumi.decodeOptionalInput(
        map['summaryMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
