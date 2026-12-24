// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DomainVerification resources.
class const DomainVerificationState({
  /// ARN of the domain verification.
  final pulumi.Input<String?>? arn,

  /// Date and time that the domain verification was created, in ISO-8601 format.
  final pulumi.Input<String?>? createdAt,

  /// Domain name to verify ownership for.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? domainName,

  /// Date and time that the domain was last successfully verified, in ISO-8601 format.
  final pulumi.Input<String?>? lastVerifiedTime,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Current status of the domain verification process. Valid values: `VERIFIED`, `PENDING`, `VERIFICATION_TIMED_OUT`.
  final pulumi.Input<String?>? status,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Name of the TXT record that must be created for domain verification.
  final pulumi.Input<String?>? txtRecordName,

  /// Value that must be added to the TXT record for domain verification.
  final pulumi.Input<String?>? txtRecordValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdAt': ?createdAt,
      'domainName': ?domainName,
      'lastVerifiedTime': ?lastVerifiedTime,
      'region': ?region,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'txtRecordName': ?txtRecordName,
      'txtRecordValue': ?txtRecordValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      lastVerifiedTime: pulumi.decodeOptionalInput(
        map['lastVerifiedTime'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      txtRecordName: pulumi.decodeOptionalInput(
        map['txtRecordName'],
        pulumi.decodeString,
      ),
      txtRecordValue: pulumi.decodeOptionalInput(
        map['txtRecordValue'],
        pulumi.decodeString,
      ),
    );
  }
}
