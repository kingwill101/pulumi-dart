// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_provider.dart';
import 'authentication_rule.dart';

/// `Authentication` defines the authentication configuration for API methods provided by an API service. Example: name: calendar.googleapis.com authentication: providers: - id: google_calendar_auth jwks_uri: https://www.googleapis.com/oauth2/v1/certs issuer: https://securetoken.google.com rules: - selector: "*" requirements: provider_id: google_calendar_auth - selector: google.calendar.Delegate oauth: canonical_scopes: https://www.googleapis.com/auth/calendar.read
class const Authentication({
  /// Defines a set of authentication providers that a service supports.
  final pulumi.Input<List<AuthProvider>?>? providers,

  /// A list of authentication rules that apply to individual API methods. **NOTE:** All service configuration rules follow "last one wins" order.
  final pulumi.Input<List<AuthenticationRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'providers':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthProvider>,
            List<Map<String, dynamic>>
          >(
            providers,
            (value) =>
                pulumi.Input.encodeList<AuthProvider, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthenticationRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  AuthenticationRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      providers: pulumi.decodeOptionalInput(
        map['providers'],
        (value) => pulumi.decodeObjectList(value, AuthProvider.fromMap),
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, AuthenticationRule.fromMap),
      ),
    );
  }
}
