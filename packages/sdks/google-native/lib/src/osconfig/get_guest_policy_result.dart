// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assignment_response.dart';
import 'package_repository_response.dart';
import 'package_response.dart';
import 'software_recipe_response.dart';

/// Result data returned by getGuestPolicy.
class const GetGuestPolicyResult({
  /// Specifies the VM instances that are assigned to this policy. This allows you to target sets or groups of VM instances by different parameters such as labels, names, OS, or zones. If left empty, all VM instances underneath this policy are targeted. At the same level in the resource hierarchy (that is within a project), the service prevents the creation of multiple policies that conflict with each other. For more information, see how the service [handles assignment conflicts](/compute/docs/os-config-management/create-guest-policy#handle-conflicts).
  final AssignmentResponse? assignment,

  /// Time this guest policy was created.
  final String? createTime,

  /// Description of the guest policy. Length of the description is limited to 1024 characters.
  final String? description,

  /// The etag for this guest policy. If this is provided on update, it must match the server's etag.
  final String? etag,

  /// Unique name of the resource in this project using one of the following forms: `projects/{project_number}/guestPolicies/{guest_policy_id}`.
  final String? name,

  /// A list of package repositories to configure on the VM instance. This is done before any other configs are applied so they can use these repos. Package repositories are only configured if the corresponding package manager(s) are available.
  final List<PackageRepositoryResponse>? packageRepositories,

  /// The software packages to be managed by this policy.
  final List<PackageResponse>? packages,

  /// A list of Recipes to install on the VM instance.
  final List<SoftwareRecipeResponse>? recipes,

  /// Last time this guest policy was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignment': ?assignment?.toMap(),
      'createTime': ?createTime,
      'description': ?description,
      'etag': ?etag,
      'name': ?name,
      'packageRepositories': ?switch (packageRepositories) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PackageRepositoryResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'packages': ?switch (packages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<PackageResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'recipes': ?switch (recipes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SoftwareRecipeResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignment: pulumi.decodeNullableObject(
        map['assignment'],
        AssignmentResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      packageRepositories: pulumi.decodeOptional(
        map['packageRepositories'],
        (value) =>
            pulumi.decodeObjectList(value, PackageRepositoryResponse.fromMap),
      ),
      packages: pulumi.decodeOptional(
        map['packages'],
        (value) => pulumi.decodeObjectList(value, PackageResponse.fromMap),
      ),
      recipes: pulumi.decodeOptional(
        map['recipes'],
        (value) =>
            pulumi.decodeObjectList(value, SoftwareRecipeResponse.fromMap),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
