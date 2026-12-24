// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_provider_response.dart';
import 'authentication_rule_response.dart';

/// `Authentication` defines the authentication configuration for API methods provided by an API service. Example: name: calendar.googleapis.com authentication: providers: - id: google_calendar_auth jwks_uri: https://www.googleapis.com/oauth2/v1/certs issuer: https://securetoken.google.com rules: - selector: "*" requirements: provider_id: google_calendar_auth - selector: google.calendar.Delegate oauth: canonical_scopes: https://www.googleapis.com/auth/calendar.read
class const AuthenticationResponse({
  /// Defines a set of authentication providers that a service supports.
  required final pulumi.Input<List<AuthProviderResponse>> providers,

  /// A list of authentication rules that apply to individual API methods. **NOTE:** All service configuration rules follow "last one wins" order.
  required final pulumi.Input<List<AuthenticationRuleResponse>> rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'providers':
          pulumi.Input.mapInputValue<
            List<AuthProviderResponse>,
            List<Map<String, dynamic>>
          >(
            providers,
            (value) =>
                pulumi.Input.encodeList<
                  AuthProviderResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rules':
          pulumi.Input.mapInputValue<
            List<AuthenticationRuleResponse>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  AuthenticationRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      providers: pulumi.decodeInput(
        map['providers'],
        (value) => pulumi.decodeObjectList(value, AuthProviderResponse.fromMap),
      ),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, AuthenticationRuleResponse.fromMap),
      ),
    );
  }
}
