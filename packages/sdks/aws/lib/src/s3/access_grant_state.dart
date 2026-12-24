// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_grant_access_grants_location_configuration.dart';
import 'access_grant_grantee.dart';

/// Input properties used for looking up and filtering AccessGrant resources.
class const AccessGrantState({
  /// ARN of the S3 Access Grant.
  final pulumi.Input<String?>? accessGrantArn,

  /// Unique ID of the S3 Access Grant.
  final pulumi.Input<String?>? accessGrantId,

  /// See `accessGrantsLocationConfiguration` Block below for more details.
  final pulumi.Input<AccessGrantAccessGrantsLocationConfiguration?>?
  accessGrantsLocationConfiguration,

  /// ID of the S3 Access Grants location to with the access grant is giving access.
  final pulumi.Input<String?>? accessGrantsLocationId,

  /// AWS account ID for the S3 Access Grants location. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? accountId,

  /// Access grant's scope.
  final pulumi.Input<String?>? grantScope,

  /// See `grantee` Block below for more details.
  final pulumi.Input<AccessGrantGrantee?>? grantee,

  /// Access grant's level of access. Valid values: `READ`, `WRITE`, `READWRITE`.
  final pulumi.Input<String?>? permission,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// If you are creating an access grant that grants access to only one object, set this to `Object`. Valid values: `Object`.
  final pulumi.Input<String?>? s3PrefixType,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessGrantArn': ?accessGrantArn,
      'accessGrantId': ?accessGrantId,
      'accessGrantsLocationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AccessGrantAccessGrantsLocationConfiguration,
            Map<String, dynamic>
          >(accessGrantsLocationConfiguration, (value) => value.toMap()),
      'accessGrantsLocationId': ?accessGrantsLocationId,
      'accountId': ?accountId,
      'grantScope': ?grantScope,
      'grantee':
          ?pulumi.Input.mapOptionalInputValue<
            AccessGrantGrantee,
            Map<String, dynamic>
          >(grantee, (value) => value.toMap()),
      'permission': ?permission,
      'region': ?region,
      's3PrefixType': ?s3PrefixType,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessGrantArn: pulumi.decodeOptionalInput(
        map['accessGrantArn'],
        pulumi.decodeString,
      ),
      accessGrantId: pulumi.decodeOptionalInput(
        map['accessGrantId'],
        pulumi.decodeString,
      ),
      accessGrantsLocationConfiguration: pulumi.decodeOptionalObjectInput(
        map['accessGrantsLocationConfiguration'],
        AccessGrantAccessGrantsLocationConfiguration.fromMap,
      ),
      accessGrantsLocationId: pulumi.decodeOptionalInput(
        map['accessGrantsLocationId'],
        pulumi.decodeString,
      ),
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      grantScope: pulumi.decodeOptionalInput(
        map['grantScope'],
        pulumi.decodeString,
      ),
      grantee: pulumi.decodeOptionalObjectInput(
        map['grantee'],
        AccessGrantGrantee.fromMap,
      ),
      permission: pulumi.decodeOptionalInput(
        map['permission'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3PrefixType: pulumi.decodeOptionalInput(
        map['s3PrefixType'],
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
    );
  }
}
