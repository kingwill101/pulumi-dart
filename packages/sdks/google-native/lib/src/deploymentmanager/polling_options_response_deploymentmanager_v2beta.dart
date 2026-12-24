// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostic_response_deploymentmanager_v2beta.dart';

class const PollingOptionsResponseDeploymentmanagerV2beta({
  /// An array of diagnostics to be collected by Deployment Manager, these diagnostics will be displayed to the user.
  required final pulumi.Input<List<DiagnosticResponseDeploymentmanagerV2beta>>
  diagnostics,

  /// JsonPath expression that determines if the request failed.
  required final pulumi.Input<String> failCondition,

  /// JsonPath expression that determines if the request is completed.
  required final pulumi.Input<String> finishCondition,

  /// JsonPath expression that evaluates to string, it indicates where to poll.
  required final pulumi.Input<String> pollingLink,

  /// JsonPath expression, after polling is completed, indicates where to fetch the resource.
  required final pulumi.Input<String> targetLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diagnostics':
          pulumi.Input.mapInputValue<
            List<DiagnosticResponseDeploymentmanagerV2beta>,
            List<Map<String, dynamic>>
          >(
            diagnostics,
            (value) =>
                pulumi.Input.encodeList<
                  DiagnosticResponseDeploymentmanagerV2beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'failCondition': failCondition,
      'finishCondition': finishCondition,
      'pollingLink': pollingLink,
      'targetLink': targetLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diagnostics: pulumi.decodeInput(
        map['diagnostics'],
        (value) => pulumi.decodeObjectList(
          value,
          DiagnosticResponseDeploymentmanagerV2beta.fromMap,
        ),
      ),
      failCondition: pulumi.decodeInput(
        map['failCondition'],
        pulumi.decodeString,
      ),
      finishCondition: pulumi.decodeInput(
        map['finishCondition'],
        pulumi.decodeString,
      ),
      pollingLink: pulumi.decodeInput(map['pollingLink'], pulumi.decodeString),
      targetLink: pulumi.decodeInput(map['targetLink'], pulumi.decodeString),
    );
  }
}
