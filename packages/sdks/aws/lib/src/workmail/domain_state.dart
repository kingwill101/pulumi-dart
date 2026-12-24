// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_record.dart';

/// Input properties used for looking up and filtering Domain resources.
class const DomainState({
  /// DKIM verification status. Values: `PENDING`, `VERIFIED`, `FAILED`.
  final pulumi.Input<String?>? dkimVerificationStatus,

  /// Mail domain name to register. Changing this forces a new resource.
  final pulumi.Input<String?>? domainName,

  /// Whether this domain is the default mail domain for the organization.
  final pulumi.Input<bool?>? isDefault,

  /// Whether this is the auto-provisioned test domain.
  final pulumi.Input<bool?>? isTestDomain,

  /// Identifier of the WorkMail organization. Changing this forces a new resource.
  final pulumi.Input<String?>? organizationId,

  /// Domain ownership verification status. Values: `PENDING`, `VERIFIED`, `FAILED`.
  final pulumi.Input<String?>? ownershipVerificationStatus,

  /// List of DNS records required for domain verification. See `records` Block below.
  final pulumi.Input<List<DomainRecord>?>? records,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dkimVerificationStatus': ?dkimVerificationStatus,
      'domainName': ?domainName,
      'isDefault': ?isDefault,
      'isTestDomain': ?isTestDomain,
      'organizationId': ?organizationId,
      'ownershipVerificationStatus': ?ownershipVerificationStatus,
      'records':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainRecord>,
            List<Map<String, dynamic>>
          >(
            records,
            (value) =>
                pulumi.Input.encodeList<DomainRecord, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dkimVerificationStatus: pulumi.decodeOptionalInput(
        map['dkimVerificationStatus'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      isTestDomain: pulumi.decodeOptionalInput(
        map['isTestDomain'],
        pulumi.decodeBool,
      ),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      ownershipVerificationStatus: pulumi.decodeOptionalInput(
        map['ownershipVerificationStatus'],
        pulumi.decodeString,
      ),
      records: pulumi.decodeOptionalInput(
        map['records'],
        (value) => pulumi.decodeObjectList(value, DomainRecord.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
