// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_requirement_response.dart';
import 'oauth_requirements_response.dart';

/// Authentication rules for the service. By default, if a method has any authentication requirements, every request must include a valid credential matching one of the requirements. It's an error to include more than one kind of credential in a single request. If a method doesn't have any auth requirements, request credentials will be ignored.
class const AuthenticationRuleResponse({
  /// If true, the service accepts API keys without any other credential. This flag only applies to HTTP and gRPC requests.
  required final pulumi.Input<bool> allowWithoutCredential,

  /// The requirements for OAuth credentials.
  required final pulumi.Input<OAuthRequirementsResponse> oauth,

  /// Requirements for additional authentication providers.
  required final pulumi.Input<List<AuthRequirementResponse>> requirements,

  /// Selects the methods to which this rule applies. Refer to selector for syntax details.
  required final pulumi.Input<String> selector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowWithoutCredential': allowWithoutCredential,
      'oauth':
          pulumi.Input.mapInputValue<
            OAuthRequirementsResponse,
            Map<String, dynamic>
          >(oauth, (value) => value.toMap()),
      'requirements':
          pulumi.Input.mapInputValue<
            List<AuthRequirementResponse>,
            List<Map<String, dynamic>>
          >(
            requirements,
            (value) =>
                pulumi.Input.encodeList<
                  AuthRequirementResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'selector': selector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowWithoutCredential: pulumi.decodeInput(
        map['allowWithoutCredential'],
        pulumi.decodeBool,
      ),
      oauth: pulumi.decodeObjectInput(
        map['oauth'],
        OAuthRequirementsResponse.fromMap,
      ),
      requirements: pulumi.decodeInput(
        map['requirements'],
        (value) =>
            pulumi.decodeObjectList(value, AuthRequirementResponse.fromMap),
      ),
      selector: pulumi.decodeInput(map['selector'], pulumi.decodeString),
    );
  }
}
