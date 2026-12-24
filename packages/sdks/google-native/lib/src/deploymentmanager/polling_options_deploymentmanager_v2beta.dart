// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostic_deploymentmanager_v2beta.dart';

class const PollingOptionsDeploymentmanagerV2beta({
  /// An array of diagnostics to be collected by Deployment Manager, these diagnostics will be displayed to the user.
  final pulumi.Input<List<DiagnosticDeploymentmanagerV2beta>?>? diagnostics,

  /// JsonPath expression that determines if the request failed.
  final pulumi.Input<String?>? failCondition,

  /// JsonPath expression that determines if the request is completed.
  final pulumi.Input<String?>? finishCondition,

  /// JsonPath expression that evaluates to string, it indicates where to poll.
  final pulumi.Input<String?>? pollingLink,

  /// JsonPath expression, after polling is completed, indicates where to fetch the resource.
  final pulumi.Input<String?>? targetLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diagnostics':
          ?pulumi.Input.mapOptionalInputValue<
            List<DiagnosticDeploymentmanagerV2beta>,
            List<Map<String, dynamic>>
          >(
            diagnostics,
            (value) =>
                pulumi.Input.encodeList<
                  DiagnosticDeploymentmanagerV2beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'failCondition': ?failCondition,
      'finishCondition': ?finishCondition,
      'pollingLink': ?pollingLink,
      'targetLink': ?targetLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diagnostics: pulumi.decodeOptionalInput(
        map['diagnostics'],
        (value) => pulumi.decodeObjectList(
          value,
          DiagnosticDeploymentmanagerV2beta.fromMap,
        ),
      ),
      failCondition: pulumi.decodeOptionalInput(
        map['failCondition'],
        pulumi.decodeString,
      ),
      finishCondition: pulumi.decodeOptionalInput(
        map['finishCondition'],
        pulumi.decodeString,
      ),
      pollingLink: pulumi.decodeOptionalInput(
        map['pollingLink'],
        pulumi.decodeString,
      ),
      targetLink: pulumi.decodeOptionalInput(
        map['targetLink'],
        pulumi.decodeString,
      ),
    );
  }
}
