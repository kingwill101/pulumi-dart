// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SessionLoggerAssociation resources.
class const SessionLoggerAssociationState({
  /// ARN of the web portal.
  final pulumi.Input<String?>? portalArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the session logger.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? sessionLoggerArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'portalArn': ?portalArn,
      'region': ?region,
      'sessionLoggerArn': ?sessionLoggerArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      portalArn: pulumi.decodeOptionalInput(
        map['portalArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sessionLoggerArn: pulumi.decodeOptionalInput(
        map['sessionLoggerArn'],
        pulumi.decodeString,
      ),
    );
  }
}
