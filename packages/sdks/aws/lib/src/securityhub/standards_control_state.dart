// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering StandardsControl resources.
class const StandardsControlState({
  /// The identifier of the security standard control.
  final pulumi.Input<String?>? controlId,

  /// The control status could be `ENABLED` or `DISABLED`. You have to specify `disabledReason` argument for `DISABLED` control status.
  final pulumi.Input<String?>? controlStatus,

  /// The date and time that the status of the security standard control was most recently updated.
  final pulumi.Input<String?>? controlStatusUpdatedAt,

  /// The standard control longer description. Provides information about what the control is checking for.
  final pulumi.Input<String?>? description,

  /// A description of the reason why you are disabling a security standard control. If you specify this attribute, `controlStatus` will be set to `DISABLED` automatically.
  final pulumi.Input<String?>? disabledReason,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The list of requirements that are related to this control.
  final pulumi.Input<List<String>?>? relatedRequirements,

  /// A link to remediation information for the control in the Security Hub user documentation.
  final pulumi.Input<String?>? remediationUrl,

  /// The severity of findings generated from this security standard control.
  final pulumi.Input<String?>? severityRating,

  /// The standards control ARN. See the AWS documentation for how to list existing controls using [`get-enabled-standards`](https://awscli.amazonaws.com/v2/documentation/api/latest/reference/securityhub/get-enabled-standards.html) and [`describe-standards-controls`](https://awscli.amazonaws.com/v2/documentation/api/latest/reference/securityhub/describe-standards-controls.html).
  final pulumi.Input<String?>? standardsControlArn,

  /// The standard control title.
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controlId': ?controlId,
      'controlStatus': ?controlStatus,
      'controlStatusUpdatedAt': ?controlStatusUpdatedAt,
      'description': ?description,
      'disabledReason': ?disabledReason,
      'region': ?region,
      'relatedRequirements': ?relatedRequirements,
      'remediationUrl': ?remediationUrl,
      'severityRating': ?severityRating,
      'standardsControlArn': ?standardsControlArn,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlId: pulumi.decodeOptionalInput(
        map['controlId'],
        pulumi.decodeString,
      ),
      controlStatus: pulumi.decodeOptionalInput(
        map['controlStatus'],
        pulumi.decodeString,
      ),
      controlStatusUpdatedAt: pulumi.decodeOptionalInput(
        map['controlStatusUpdatedAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disabledReason: pulumi.decodeOptionalInput(
        map['disabledReason'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      relatedRequirements: pulumi.decodeOptionalInput(
        map['relatedRequirements'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      remediationUrl: pulumi.decodeOptionalInput(
        map['remediationUrl'],
        pulumi.decodeString,
      ),
      severityRating: pulumi.decodeOptionalInput(
        map['severityRating'],
        pulumi.decodeString,
      ),
      standardsControlArn: pulumi.decodeOptionalInput(
        map['standardsControlArn'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
