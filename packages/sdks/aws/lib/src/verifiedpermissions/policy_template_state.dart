// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PolicyTemplate resources.
class const PolicyTemplateState({
  /// Date the policy template was created.
  final pulumi.Input<String?>? createdDate,

  /// Provides a description for the policy template.
  final pulumi.Input<String?>? description,

  /// ID of the Policy Store.
  final pulumi.Input<String?>? policyStoreId,

  /// ID of the policy template.
  final pulumi.Input<String?>? policyTemplateId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Content of the statement, written in Cedar policy language.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? statement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdDate': ?createdDate,
      'description': ?description,
      'policyStoreId': ?policyStoreId,
      'policyTemplateId': ?policyTemplateId,
      'region': ?region,
      'statement': ?statement,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdDate: pulumi.decodeOptionalInput(
        map['createdDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      policyStoreId: pulumi.decodeOptionalInput(
        map['policyStoreId'],
        pulumi.decodeString,
      ),
      policyTemplateId: pulumi.decodeOptionalInput(
        map['policyTemplateId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      statement: pulumi.decodeOptionalInput(
        map['statement'],
        pulumi.decodeString,
      ),
    );
  }
}
