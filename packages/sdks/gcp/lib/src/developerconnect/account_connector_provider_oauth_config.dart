// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountConnectorProviderOauthConfig({
  /// User selected scopes to apply to the Oauth config
  /// In the event of changing scopes, user records under AccountConnector will
  /// be deleted and users will re-auth again.
  required final pulumi.Input<List<String>> scopes,

  /// Possible values:
  /// GITHUB
  /// GITLAB
  /// GOOGLE
  /// SENTRY
  /// ROVO
  /// NEW_RELIC
  /// DATASTAX
  /// DYNATRACE
  final pulumi.Input<String?>? systemProviderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scopes': scopes,
      'systemProviderId': ?systemProviderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      systemProviderId: pulumi.decodeOptionalInput(
        map['systemProviderId'],
        pulumi.decodeString,
      ),
    );
  }
}
