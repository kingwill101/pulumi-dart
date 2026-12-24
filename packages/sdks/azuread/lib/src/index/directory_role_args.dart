// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_directory_role_directory_role_args_doc}
/// The set of arguments for DirectoryRole.
/// {@endtemplate}
/// {@macro pulumi_index_directory_role_directory_role_args_doc}
class const DirectoryRoleArgs({
  /// The display name of the directory role to activate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? displayName,

  /// The object ID of the role template from which to activate the directory role. Changing this forces a new resource to be created.
  ///
  /// &gt; Either `displayName` or `templateId` must be specified.
  final pulumi.Input<String?>? templateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'templateId': ?templateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      templateId: pulumi.decodeOptionalInput(
        map['templateId'],
        pulumi.decodeString,
      ),
    );
  }
}
