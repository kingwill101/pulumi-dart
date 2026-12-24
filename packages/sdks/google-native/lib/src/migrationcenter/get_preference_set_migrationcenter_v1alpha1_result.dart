// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_preferences_response_migrationcenter_v1alpha1.dart';

/// Result data returned by getPreferenceSet.
class const GetPreferenceSetMigrationcenterV1alpha1Result({
  /// The timestamp when the preference set was created.
  final String? createTime,

  /// A description of the preference set.
  final String? description,

  /// User-friendly display name. Maximum length is 63 characters.
  final String? displayName,

  /// Name of the preference set.
  final String? name,

  /// The timestamp when the preference set was last updated.
  final String? updateTime,

  /// A set of preferences that applies to all virtual machines in the context.
  final VirtualMachinePreferencesResponseMigrationcenterV1alpha1?
  virtualMachinePreferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'name': ?name,
      'updateTime': ?updateTime,
      'virtualMachinePreferences': ?virtualMachinePreferences?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      virtualMachinePreferences: pulumi.decodeNullableObject(
        map['virtualMachinePreferences'],
        VirtualMachinePreferencesResponseMigrationcenterV1alpha1.fromMap,
      ),
    );
  }
}
