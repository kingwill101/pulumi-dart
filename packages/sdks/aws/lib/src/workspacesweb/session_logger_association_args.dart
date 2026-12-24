// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workspacesweb_session_logger_association_session_logger_association_args_doc}
/// The set of arguments for SessionLoggerAssociation.
/// {@endtemplate}
/// {@macro pulumi_workspacesweb_session_logger_association_session_logger_association_args_doc}
class const SessionLoggerAssociationArgs({
  /// ARN of the web portal.
  required final pulumi.Input<String> portalArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the session logger.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> sessionLoggerArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'portalArn': portalArn,
      'region': ?region,
      'sessionLoggerArn': sessionLoggerArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      portalArn: pulumi.decodeInput(map['portalArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sessionLoggerArn: pulumi.decodeInput(
        map['sessionLoggerArn'],
        pulumi.decodeString,
      ),
    );
  }
}
