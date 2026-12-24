// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountMembersResultPolicyPermissionGroupMeta({
  /// A category used to group permission groups.
  required final pulumi.Input<String> category,

  /// Indicates whether the permission group is deprecated.
  required final pulumi.Input<String> deprecated,

  /// Additional information about the permission group.
  required final pulumi.Input<String> description,

  /// Indicates whether the permission group can be edited.
  required final pulumi.Input<String> editable,

  /// The planned end-of-life date and time, when provided.
  required final pulumi.Input<String> eolAt,

  /// A label identifying the permission group.
  required final pulumi.Input<String> label,

  /// The scope associated with the permission group.
  required final pulumi.Input<String> scopes,

  /// Indicates the permission group's availability or visibility.
  required final pulumi.Input<String> visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'deprecated': deprecated,
      'description': description,
      'editable': editable,
      'eolAt': eolAt,
      'label': label,
      'scopes': scopes,
      'visibility': visibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      deprecated: pulumi.decodeInput(map['deprecated'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      editable: pulumi.decodeInput(map['editable'], pulumi.decodeString),
      eolAt: pulumi.decodeInput(map['eolAt'], pulumi.decodeString),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      scopes: pulumi.decodeInput(map['scopes'], pulumi.decodeString),
      visibility: pulumi.decodeInput(map['visibility'], pulumi.decodeString),
    );
  }
}
