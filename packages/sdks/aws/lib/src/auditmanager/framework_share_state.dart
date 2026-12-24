// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FrameworkShare resources.
class const FrameworkShareState({
  /// Comment from the sender about the share request.
  final pulumi.Input<String?>? comment,

  /// Amazon Web Services account of the recipient.
  final pulumi.Input<String?>? destinationAccount,

  /// Amazon Web Services region of the recipient.
  final pulumi.Input<String?>? destinationRegion,

  /// Unique identifier for the shared custom framework.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? frameworkId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of the share request.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'destinationAccount': ?destinationAccount,
      'destinationRegion': ?destinationRegion,
      'frameworkId': ?frameworkId,
      'region': ?region,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      destinationAccount: pulumi.decodeOptionalInput(
        map['destinationAccount'],
        pulumi.decodeString,
      ),
      destinationRegion: pulumi.decodeOptionalInput(
        map['destinationRegion'],
        pulumi.decodeString,
      ),
      frameworkId: pulumi.decodeOptionalInput(
        map['frameworkId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
