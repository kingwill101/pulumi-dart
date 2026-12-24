// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityhub_standards_control_association_standards_control_association_args_doc}
/// The set of arguments for StandardsControlAssociation.
/// {@endtemplate}
/// {@macro pulumi_securityhub_standards_control_association_standards_control_association_args_doc}
class const StandardsControlAssociationArgs({
  /// The desired enablement status of the control in the standard. Valid values: `ENABLED`, `DISABLED`.
  required final pulumi.Input<String> associationStatus,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The unique identifier for the security control whose enablement status you want to update.
  required final pulumi.Input<String> securityControlId,

  /// ARN of the standard in which you want to update the control's enablement status.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> standardsArn,

  /// The reason for updating the control's enablement status in the standard. Required when `associationStatus` is `DISABLED`.
  final pulumi.Input<String?>? updatedReason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associationStatus': associationStatus,
      'region': ?region,
      'securityControlId': securityControlId,
      'standardsArn': standardsArn,
      'updatedReason': ?updatedReason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associationStatus: pulumi.decodeInput(
        map['associationStatus'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityControlId: pulumi.decodeInput(
        map['securityControlId'],
        pulumi.decodeString,
      ),
      standardsArn: pulumi.decodeInput(
        map['standardsArn'],
        pulumi.decodeString,
      ),
      updatedReason: pulumi.decodeOptionalInput(
        map['updatedReason'],
        pulumi.decodeString,
      ),
    );
  }
}
