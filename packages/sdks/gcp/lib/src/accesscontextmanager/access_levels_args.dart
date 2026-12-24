// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_levels_access_level.dart';

/// {@template pulumi_accesscontextmanager_access_levels_access_levels_args_doc}
/// The set of arguments for AccessLevels.
/// {@endtemplate}
/// {@macro pulumi_accesscontextmanager_access_levels_access_levels_args_doc}
class const AccessLevelsArgs({
  /// The desired Access Levels that should replace all existing Access Levels in the Access Policy.
  /// Structure is documented below.
  final pulumi.Input<List<AccessLevelsAccessLevel>?>? accessLevels,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The AccessPolicy this AccessLevel lives in.
  /// Format: accessPolicies/{policy_id}
  required final pulumi.Input<String> parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLevels':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessLevelsAccessLevel>,
            List<Map<String, dynamic>>
          >(
            accessLevels,
            (value) =>
                pulumi.Input.encodeList<
                  AccessLevelsAccessLevel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deletionPolicy': ?deletionPolicy,
      'parent': parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLevels: pulumi.decodeOptionalInput(
        map['accessLevels'],
        (value) =>
            pulumi.decodeObjectList(value, AccessLevelsAccessLevel.fromMap),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
    );
  }
}
