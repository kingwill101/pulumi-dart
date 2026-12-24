// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Template Options for the static site.
class const StaticSiteTemplateOptionsResponse({
  /// Description of the newly generated repository.
  final pulumi.Input<String?>? description,

  /// Whether or not the newly generated repository is a private repository. Defaults to false (i.e. public).
  final pulumi.Input<bool?>? isPrivate,

  /// Owner of the newly generated repository.
  final pulumi.Input<String?>? owner,

  /// Name of the newly generated repository.
  final pulumi.Input<String?>? repositoryName,

  /// URL of the template repository. The newly generated repository will be based on this one.
  final pulumi.Input<String?>? templateRepositoryUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'isPrivate': ?isPrivate,
      'owner': ?owner,
      'repositoryName': ?repositoryName,
      'templateRepositoryUrl': ?templateRepositoryUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      isPrivate: pulumi.decodeOptionalInput(
        map['isPrivate'],
        pulumi.decodeBool,
      ),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      repositoryName: pulumi.decodeOptionalInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
      templateRepositoryUrl: pulumi.decodeOptionalInput(
        map['templateRepositoryUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
