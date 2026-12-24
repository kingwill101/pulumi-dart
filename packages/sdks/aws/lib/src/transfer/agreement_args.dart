// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_transfer_agreement_agreement_args_doc}
/// The set of arguments for Agreement.
/// {@endtemplate}
/// {@macro pulumi_transfer_agreement_agreement_args_doc}
class const AgreementArgs({
  /// IAM Role which provides read and write access to the parent directory of the file location mentioned in the StartFileTransfer request.
  required final pulumi.Input<String> accessRole,

  /// Landing directory for the files transferred by using the AS2 protocol.
  required final pulumi.Input<String> baseDirectory,

  /// Optional description of the transdfer.
  final pulumi.Input<String?>? description,

  /// Unique identifier for the AS2 local profile.
  required final pulumi.Input<String> localProfileId,

  /// Unique identifier for the AS2 partner profile.
  required final pulumi.Input<String> partnerProfileId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Unique server identifier for the server instance. This is the specific server the agreement uses.
  required final pulumi.Input<String> serverId,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessRole': accessRole,
      'baseDirectory': baseDirectory,
      'description': ?description,
      'localProfileId': localProfileId,
      'partnerProfileId': partnerProfileId,
      'region': ?region,
      'serverId': serverId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessRole: pulumi.decodeInput(map['accessRole'], pulumi.decodeString),
      baseDirectory: pulumi.decodeInput(
        map['baseDirectory'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      localProfileId: pulumi.decodeInput(
        map['localProfileId'],
        pulumi.decodeString,
      ),
      partnerProfileId: pulumi.decodeInput(
        map['partnerProfileId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serverId: pulumi.decodeInput(map['serverId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
