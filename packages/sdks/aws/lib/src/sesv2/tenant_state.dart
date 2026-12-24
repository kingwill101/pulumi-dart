// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Tenant resources.
class const TenantState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Current sending status of the tenant.
  final pulumi.Input<String?>? sendingStatus,

  /// Map of tags to assign to the tenant.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the tenant, including provider default tags.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ARN of the Tenant.
  final pulumi.Input<String?>? tenantArn,

  /// ID of the Tenant.
  final pulumi.Input<String?>? tenantId,

  /// Name of the SESV2 tenant.  The name must be unique within the AWS account and Region.  Changing the tenant name forces creation of a new tenant.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? tenantName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'sendingStatus': ?sendingStatus,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'tenantArn': ?tenantArn,
      'tenantId': ?tenantId,
      'tenantName': ?tenantName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sendingStatus: pulumi.decodeOptionalInput(
        map['sendingStatus'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantArn: pulumi.decodeOptionalInput(
        map['tenantArn'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      tenantName: pulumi.decodeOptionalInput(
        map['tenantName'],
        pulumi.decodeString,
      ),
    );
  }
}
