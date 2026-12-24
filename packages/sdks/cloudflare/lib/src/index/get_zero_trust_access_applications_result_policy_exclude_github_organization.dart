// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultPolicyExcludeGithubOrganization({
  /// The ID of your Github identity provider.
  required final pulumi.Input<String> identityProviderId,

  /// The name of the organization.
  required final pulumi.Input<String> name,

  /// The name of the team
  required final pulumi.Input<String> team,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityProviderId': identityProviderId,
      'name': name,
      'team': team,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityProviderId: pulumi.decodeInput(
        map['identityProviderId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      team: pulumi.decodeInput(map['team'], pulumi.decodeString),
    );
  }
}
