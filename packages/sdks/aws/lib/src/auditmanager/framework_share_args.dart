// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_auditmanager_framework_share_framework_share_args_doc}
/// The set of arguments for FrameworkShare.
/// {@endtemplate}
/// {@macro pulumi_auditmanager_framework_share_framework_share_args_doc}
class const FrameworkShareArgs({
  /// Comment from the sender about the share request.
  final pulumi.Input<String?>? comment,

  /// Amazon Web Services account of the recipient.
  required final pulumi.Input<String> destinationAccount,

  /// Amazon Web Services region of the recipient.
  required final pulumi.Input<String> destinationRegion,

  /// Unique identifier for the shared custom framework.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> frameworkId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'destinationAccount': destinationAccount,
      'destinationRegion': destinationRegion,
      'frameworkId': frameworkId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      destinationAccount: pulumi.decodeInput(
        map['destinationAccount'],
        pulumi.decodeString,
      ),
      destinationRegion: pulumi.decodeInput(
        map['destinationRegion'],
        pulumi.decodeString,
      ),
      frameworkId: pulumi.decodeInput(map['frameworkId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
