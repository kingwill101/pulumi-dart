// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RepositoryInitialConfig({
  /// Default branch name of the repository.
  final pulumi.Input<String?>? defaultBranch,

  /// List of gitignore template names user can choose from.
  /// Valid values can be viewed at https://cloud.google.com/secure-source-manager/docs/reference/rest/v1/projects.locations.repositories#initialconfig.
  final pulumi.Input<List<String>?>? gitignores,

  /// License template name user can choose from.
  /// Valid values can be viewed at https://cloud.google.com/secure-source-manager/docs/reference/rest/v1/projects.locations.repositories#initialconfig.
  final pulumi.Input<String?>? license,

  /// README template name.
  /// Valid values can be viewed at https://cloud.google.com/secure-source-manager/docs/reference/rest/v1/projects.locations.repositories#initialconfig.
  final pulumi.Input<String?>? readme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultBranch': ?defaultBranch,
      'gitignores': ?gitignores,
      'license': ?license,
      'readme': ?readme,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultBranch: pulumi.decodeOptionalInput(
        map['defaultBranch'],
        pulumi.decodeString,
      ),
      gitignores: pulumi.decodeOptionalInput(
        map['gitignores'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      license: pulumi.decodeOptionalInput(map['license'], pulumi.decodeString),
      readme: pulumi.decodeOptionalInput(map['readme'], pulumi.decodeString),
    );
  }
}
