// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTagKeysKey({
  /// Regular expression constraint for dynamic tag values, follows RE2 syntax. If present, it implicitly allows dynamic values (constrained by the regex).
  required final pulumi.Input<String> allowedValuesRegex,

  /// Creation time.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  required final pulumi.Input<String> createTime,

  /// Whether Terraform will be prevented from destroying the instance. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'terraform apply' would delete the instance,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  required final pulumi.Input<String> deletionPolicy,

  /// User-assigned description of the TagKey.
  required final pulumi.Input<String> description,

  /// an identifier for the resource with format `tagKeys/{{name}}`
  required final pulumi.Input<String> name,

  /// Namespaced name of the TagKey which is in the format `{parentNamespace}/{shortName}`.
  required final pulumi.Input<String> namespacedName,

  /// The resource name of the parent organization or project. It can be in format `organizations/{org_id}` or `projects/{project_id_or_number}`.
  required final pulumi.Input<String> parent,

  /// A purpose denotes that this Tag is intended for use in policies of a specific policy engine, and will involve that policy engine in management operations involving this Tag. A purpose does not grant a policy engine exclusive rights to the Tag, and it may be referenced by other policy engines.
  required final pulumi.Input<String> purpose,

  /// Purpose data corresponds to the policy system that the tag is intended for. See documentation for Purpose for formatting of this field.
  required final pulumi.Input<Map<String, String>> purposeData,

  /// The user friendly name for a TagKey. The short name should be unique for TagKeys wihting the same tag namespace.
  required final pulumi.Input<String> shortName,

  /// Update time.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedValuesRegex': allowedValuesRegex,
      'createTime': createTime,
      'deletionPolicy': deletionPolicy,
      'description': description,
      'name': name,
      'namespacedName': namespacedName,
      'parent': parent,
      'purpose': purpose,
      'purposeData': purposeData,
      'shortName': shortName,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedValuesRegex: pulumi.decodeInput(
        map['allowedValuesRegex'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespacedName: pulumi.decodeInput(
        map['namespacedName'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      purpose: pulumi.decodeInput(map['purpose'], pulumi.decodeString),
      purposeData: pulumi.decodeInput(
        map['purposeData'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      shortName: pulumi.decodeInput(map['shortName'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
