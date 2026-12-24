// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Agreement resources.
class const AgreementState({
  /// IAM Role which provides read and write access to the parent directory of the file location mentioned in the StartFileTransfer request.
  final pulumi.Input<String?>? accessRole,

  /// Unique identifier for the AS2 agreement.
  final pulumi.Input<String?>? agreementId,

  /// ARN of the agreement.
  final pulumi.Input<String?>? arn,

  /// Landing directory for the files transferred by using the AS2 protocol.
  final pulumi.Input<String?>? baseDirectory,

  /// Optional description of the transdfer.
  final pulumi.Input<String?>? description,

  /// Unique identifier for the AS2 local profile.
  final pulumi.Input<String?>? localProfileId,

  /// Unique identifier for the AS2 partner profile.
  final pulumi.Input<String?>? partnerProfileId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Unique server identifier for the server instance. This is the specific server the agreement uses.
  final pulumi.Input<String?>? serverId,

  /// Status of the agreement which is either ACTIVE or INACTIVE.
  final pulumi.Input<String?>? status,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessRole': ?accessRole,
      'agreementId': ?agreementId,
      'arn': ?arn,
      'baseDirectory': ?baseDirectory,
      'description': ?description,
      'localProfileId': ?localProfileId,
      'partnerProfileId': ?partnerProfileId,
      'region': ?region,
      'serverId': ?serverId,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessRole: pulumi.decodeOptionalInput(
        map['accessRole'],
        pulumi.decodeString,
      ),
      agreementId: pulumi.decodeOptionalInput(
        map['agreementId'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      baseDirectory: pulumi.decodeOptionalInput(
        map['baseDirectory'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      localProfileId: pulumi.decodeOptionalInput(
        map['localProfileId'],
        pulumi.decodeString,
      ),
      partnerProfileId: pulumi.decodeOptionalInput(
        map['partnerProfileId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serverId: pulumi.decodeOptionalInput(
        map['serverId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
