// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'preference_set_virtual_machine_preferences.dart';

/// {@template pulumi_migrationcenter_preference_set_preference_set_args_doc}
/// The set of arguments for PreferenceSet.
/// {@endtemplate}
/// {@macro pulumi_migrationcenter_preference_set_preference_set_args_doc}
class const PreferenceSetArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A description of the preference set.
  final pulumi.Input<String?>? description,

  /// User-friendly display name. Maximum length is 63 characters.
  final pulumi.Input<String?>? displayName,

  /// Part of `parent`. See documentation of `projectsId`.
  required final pulumi.Input<String> location,

  /// Required. User specified ID for the preference set. It will become the last component of the preference set name. The ID must be unique within the project, must conform with RFC-1034, is restricted to lower-cased letters, and has a maximum length of 63 characters. The ID must match the regular expression `a-z?`.
  required final pulumi.Input<String> preferenceSetId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// VirtualMachinePreferences enables you to create sets of assumptions, for example, a geographical location and pricing track, for your migrated virtual machines. The set of preferences influence recommendations for migrating virtual machine assets.
  /// Structure is documented below.
  final pulumi.Input<PreferenceSetVirtualMachinePreferences?>?
  virtualMachinePreferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'location': location,
      'preferenceSetId': preferenceSetId,
      'project': ?project,
      'virtualMachinePreferences':
          ?pulumi.Input.mapOptionalInputValue<
            PreferenceSetVirtualMachinePreferences,
            Map<String, dynamic>
          >(virtualMachinePreferences, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      preferenceSetId: pulumi.decodeInput(
        map['preferenceSetId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      virtualMachinePreferences: pulumi.decodeOptionalObjectInput(
        map['virtualMachinePreferences'],
        PreferenceSetVirtualMachinePreferences.fromMap,
      ),
    );
  }
}
