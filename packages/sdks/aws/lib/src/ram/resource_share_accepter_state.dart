// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ResourceShareAccepter resources.
class const ResourceShareAccepterState({
  /// ARN of the resource share invitation.
  final pulumi.Input<String?>? invitationArn,

  /// Account ID of the receiver account which accepts the invitation.
  final pulumi.Input<String?>? receiverAccountId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of the resource ARNs shared via the resource share.
  final pulumi.Input<List<String>?>? resources,

  /// Account ID of the sender account which submits the invitation.
  final pulumi.Input<String?>? senderAccountId,

  /// ARN of the resource share.
  final pulumi.Input<String?>? shareArn,

  /// ID of the resource share as displayed in the console.
  final pulumi.Input<String?>? shareId,

  /// Name of the resource share.
  final pulumi.Input<String?>? shareName,

  /// Status of the resource share (ACTIVE, PENDING, FAILED, DELETING, DELETED).
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'invitationArn': ?invitationArn,
      'receiverAccountId': ?receiverAccountId,
      'region': ?region,
      'resources': ?resources,
      'senderAccountId': ?senderAccountId,
      'shareArn': ?shareArn,
      'shareId': ?shareId,
      'shareName': ?shareName,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      invitationArn: pulumi.decodeOptionalInput(
        map['invitationArn'],
        pulumi.decodeString,
      ),
      receiverAccountId: pulumi.decodeOptionalInput(
        map['receiverAccountId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      senderAccountId: pulumi.decodeOptionalInput(
        map['senderAccountId'],
        pulumi.decodeString,
      ),
      shareArn: pulumi.decodeOptionalInput(
        map['shareArn'],
        pulumi.decodeString,
      ),
      shareId: pulumi.decodeOptionalInput(map['shareId'], pulumi.decodeString),
      shareName: pulumi.decodeOptionalInput(
        map['shareName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
