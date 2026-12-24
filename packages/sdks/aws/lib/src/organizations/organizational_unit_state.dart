// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organizational_unit_account.dart';

/// Input properties used for looking up and filtering OrganizationalUnit resources.
class const OrganizationalUnitState({
  /// List of child accounts for this Organizational Unit. Does not return account information for child Organizational Units. All elements have these attributes:
  final pulumi.Input<List<OrganizationalUnitAccount>?>? accounts,

  /// ARN of the organizational unit
  final pulumi.Input<String?>? arn,

  /// Name for the organizational unit
  final pulumi.Input<String?>? name,

  /// ID of the parent organizational unit, which may be the root
  final pulumi.Input<String?>? parentId,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<OrganizationalUnitAccount>,
            List<Map<String, dynamic>>
          >(
            accounts,
            (value) =>
                pulumi.Input.encodeList<
                  OrganizationalUnitAccount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'arn': ?arn,
      'name': ?name,
      'parentId': ?parentId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accounts: pulumi.decodeOptionalInput(
        map['accounts'],
        (value) =>
            pulumi.decodeObjectList(value, OrganizationalUnitAccount.fromMap),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parentId: pulumi.decodeOptionalInput(
        map['parentId'],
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
