// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_grant_access_grants_location_configuration.dart';
import 'access_grant_grantee.dart';

/// {@template pulumi_s3_control_access_grant_access_grant_args_doc}
/// The set of arguments for AccessGrant.
/// {@endtemplate}
/// {@macro pulumi_s3_control_access_grant_access_grant_args_doc}
class const AccessGrantArgs({
  /// See `accessGrantsLocationConfiguration` Block below for more details.
  final pulumi.Input<AccessGrantAccessGrantsLocationConfiguration?>?
  accessGrantsLocationConfiguration,

  /// ID of the S3 Access Grants location to with the access grant is giving access.
  required final pulumi.Input<String> accessGrantsLocationId,

  /// AWS account ID for the S3 Access Grants location. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? accountId,

  /// See `grantee` Block below for more details.
  required final pulumi.Input<AccessGrantGrantee> grantee,

  /// Access grant's level of access. Valid values: `READ`, `WRITE`, `READWRITE`.
  required final pulumi.Input<String> permission,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// If you are creating an access grant that grants access to only one object, set this to `Object`. Valid values: `Object`.
  final pulumi.Input<String?>? s3PrefixType,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessGrantsLocationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AccessGrantAccessGrantsLocationConfiguration,
            Map<String, dynamic>
          >(accessGrantsLocationConfiguration, (value) => value.toMap()),
      'accessGrantsLocationId': accessGrantsLocationId,
      'accountId': ?accountId,
      'grantee':
          pulumi.Input.mapInputValue<AccessGrantGrantee, Map<String, dynamic>>(
            grantee,
            (value) => value.toMap(),
          ),
      'permission': permission,
      'region': ?region,
      's3PrefixType': ?s3PrefixType,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessGrantsLocationConfiguration: pulumi.decodeOptionalObjectInput(
        map['accessGrantsLocationConfiguration'],
        AccessGrantAccessGrantsLocationConfiguration.fromMap,
      ),
      accessGrantsLocationId: pulumi.decodeInput(
        map['accessGrantsLocationId'],
        pulumi.decodeString,
      ),
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      grantee: pulumi.decodeObjectInput(
        map['grantee'],
        AccessGrantGrantee.fromMap,
      ),
      permission: pulumi.decodeInput(map['permission'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3PrefixType: pulumi.decodeOptionalInput(
        map['s3PrefixType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
