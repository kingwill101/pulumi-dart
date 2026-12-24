// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_integrations_custom_vcsrepository_args_doc}
/// The set of arguments for CustomVCSRepository.
/// {@endtemplate}
/// {@macro pulumi_api_integrations_custom_vcsrepository_args_doc}
class const CustomVCSRepositoryArgs({
  /// Human-readable display name for the repository. If not provided, the name is used for display purposes.
  final pulumi.Input<String?>? displayName,

  /// The custom VCS integration identifier
  required final pulumi.Input<String> integrationId,

  /// Repository name or path, joined with the integration's base URL to form the clone URL (e.g. 'myrepo' or 'subgroup/myrepo')
  required final pulumi.Input<String> name,

  /// The organization name
  required final pulumi.Input<String> orgName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'integrationId': integrationId,
      'name': name,
      'orgName': orgName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      integrationId: pulumi.decodeInput(
        map['integrationId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
    );
  }
}
