// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of ServerSiteResource.
class const SiteHealthSummaryResponse({
  /// Gets or sets the count of affected objects.
  final pulumi.Input<double?>? affectedObjectsCount,

  /// Gets the affected resource type.
  required final pulumi.Input<String> affectedResourceType,

  /// Gets or sets the affected resources.
  final pulumi.Input<List<String>?>? affectedResources,

  /// Gets the appliance name.
  required final pulumi.Input<String> applianceName,

  /// Gets the error code.
  required final pulumi.Input<String> errorCode,

  /// Gets the error Id.
  required final pulumi.Input<double> errorId,

  /// Gets the error message.
  required final pulumi.Input<String> errorMessage,

  /// Gets or sets sources of the exception.
  final pulumi.Input<List<String>?>? fabricLayoutUpdateSources,

  /// Gets or sets the hit count of the error.
  final pulumi.Input<double?>? hitCount,

  /// Gets the remediation guidance.
  required final pulumi.Input<String> remediationGuidance,

  /// Gets the severity of error.
  required final pulumi.Input<String> severity,

  /// Gets the summary message.
  required final pulumi.Input<String> summaryMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affectedObjectsCount': ?affectedObjectsCount,
      'affectedResourceType': affectedResourceType,
      'affectedResources': ?affectedResources,
      'applianceName': applianceName,
      'errorCode': errorCode,
      'errorId': errorId,
      'errorMessage': errorMessage,
      'fabricLayoutUpdateSources': ?fabricLayoutUpdateSources,
      'hitCount': ?hitCount,
      'remediationGuidance': remediationGuidance,
      'severity': severity,
      'summaryMessage': summaryMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      affectedObjectsCount: pulumi.decodeOptionalInput(
        map['affectedObjectsCount'],
        pulumi.decodeNumber,
      ),
      affectedResourceType: pulumi.decodeInput(
        map['affectedResourceType'],
        pulumi.decodeString,
      ),
      affectedResources: pulumi.decodeOptionalInput(
        map['affectedResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      applianceName: pulumi.decodeInput(
        map['applianceName'],
        pulumi.decodeString,
      ),
      errorCode: pulumi.decodeInput(map['errorCode'], pulumi.decodeString),
      errorId: pulumi.decodeInput(map['errorId'], pulumi.decodeNumber),
      errorMessage: pulumi.decodeInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      fabricLayoutUpdateSources: pulumi.decodeOptionalInput(
        map['fabricLayoutUpdateSources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hitCount: pulumi.decodeOptionalInput(
        map['hitCount'],
        pulumi.decodeNumber,
      ),
      remediationGuidance: pulumi.decodeInput(
        map['remediationGuidance'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      summaryMessage: pulumi.decodeInput(
        map['summaryMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
