// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The governance rule metadata
class const GovernanceRuleMetadataResponse({
  /// Governance rule Created by object id (GUID)
  required final pulumi.Input<String> createdBy,

  /// Governance rule creation date
  required final pulumi.Input<String> createdOn,

  /// Governance rule last updated by object id (GUID)
  required final pulumi.Input<String> updatedBy,

  /// Governance rule last update date
  required final pulumi.Input<String> updatedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdBy': createdBy,
      'createdOn': createdOn,
      'updatedBy': updatedBy,
      'updatedOn': updatedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdBy: pulumi.decodeInput(map['createdBy'], pulumi.decodeString),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      updatedBy: pulumi.decodeInput(map['updatedBy'], pulumi.decodeString),
      updatedOn: pulumi.decodeInput(map['updatedOn'], pulumi.decodeString),
    );
  }
}
