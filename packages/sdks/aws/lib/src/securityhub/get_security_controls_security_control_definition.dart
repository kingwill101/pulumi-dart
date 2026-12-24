// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSecurityControlsSecurityControlDefinition({
  /// Whether the security control is available in the current AWS Region. Valid values: `AVAILABLE`, `UNAVAILABLE`.
  required final pulumi.Input<String> currentRegionAvailability,

  /// Security control properties that you can customize.
  required final pulumi.Input<List<String>> customizableProperties,

  /// Description of the security control across standards.
  required final pulumi.Input<String> description,

  /// Link to Security Hub CSPM documentation that explains how to remediate a failed finding for the security control.
  required final pulumi.Input<String> remediationUrl,

  /// Unique identifier of the security control across standards.
  required final pulumi.Input<String> securityControlId,

  /// Severity of the security control. Valid values: `LOW`, `MEDIUM`, `HIGH`, `CRITICAL`.
  required final pulumi.Input<String> severityRating,

  /// Title of the security control.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentRegionAvailability': currentRegionAvailability,
      'customizableProperties': customizableProperties,
      'description': description,
      'remediationUrl': remediationUrl,
      'securityControlId': securityControlId,
      'severityRating': severityRating,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentRegionAvailability: pulumi.decodeInput(
        map['currentRegionAvailability'],
        pulumi.decodeString,
      ),
      customizableProperties: pulumi.decodeInput(
        map['customizableProperties'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      remediationUrl: pulumi.decodeInput(
        map['remediationUrl'],
        pulumi.decodeString,
      ),
      securityControlId: pulumi.decodeInput(
        map['securityControlId'],
        pulumi.decodeString,
      ),
      severityRating: pulumi.decodeInput(
        map['severityRating'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
