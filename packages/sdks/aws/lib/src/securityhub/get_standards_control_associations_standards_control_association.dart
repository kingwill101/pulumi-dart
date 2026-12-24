// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetStandardsControlAssociationsStandardsControlAssociation({
  /// Enablement status of a control in a specific standard.
  required final pulumi.Input<String> associationStatus,

  /// List of underlying requirements in the compliance framework related to the standard.
  required final pulumi.Input<List<String>> relatedRequirements,

  /// ARN of the security control.
  required final pulumi.Input<String> securityControlArn,

  /// The identifier of the control (identified with `SecurityControlId`, `SecurityControlArn`, or a mix of both parameters).
  required final pulumi.Input<String> securityControlId,

  /// ARN of the standard.
  required final pulumi.Input<String> standardsArn,

  /// Description of the standard.
  required final pulumi.Input<String> standardsControlDescription,

  /// Title of the standard.
  required final pulumi.Input<String> standardsControlTitle,

  /// Last time that a control's enablement status in a specified standard was updated.
  required final pulumi.Input<String> updatedAt,

  /// Reason for updating a control's enablement status in a specified standard.
  required final pulumi.Input<String> updatedReason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associationStatus': associationStatus,
      'relatedRequirements': relatedRequirements,
      'securityControlArn': securityControlArn,
      'securityControlId': securityControlId,
      'standardsArn': standardsArn,
      'standardsControlDescription': standardsControlDescription,
      'standardsControlTitle': standardsControlTitle,
      'updatedAt': updatedAt,
      'updatedReason': updatedReason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associationStatus: pulumi.decodeInput(
        map['associationStatus'],
        pulumi.decodeString,
      ),
      relatedRequirements: pulumi.decodeInput(
        map['relatedRequirements'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityControlArn: pulumi.decodeInput(
        map['securityControlArn'],
        pulumi.decodeString,
      ),
      securityControlId: pulumi.decodeInput(
        map['securityControlId'],
        pulumi.decodeString,
      ),
      standardsArn: pulumi.decodeInput(
        map['standardsArn'],
        pulumi.decodeString,
      ),
      standardsControlDescription: pulumi.decodeInput(
        map['standardsControlDescription'],
        pulumi.decodeString,
      ),
      standardsControlTitle: pulumi.decodeInput(
        map['standardsControlTitle'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      updatedReason: pulumi.decodeInput(
        map['updatedReason'],
        pulumi.decodeString,
      ),
    );
  }
}
