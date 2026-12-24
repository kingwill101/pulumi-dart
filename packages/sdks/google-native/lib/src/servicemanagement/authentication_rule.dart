// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_requirement.dart';
import 'oauth_requirements.dart';

/// Authentication rules for the service. By default, if a method has any authentication requirements, every request must include a valid credential matching one of the requirements. It's an error to include more than one kind of credential in a single request. If a method doesn't have any auth requirements, request credentials will be ignored.
class const AuthenticationRule({
  /// If true, the service accepts API keys without any other credential. This flag only applies to HTTP and gRPC requests.
  final pulumi.Input<bool?>? allowWithoutCredential,

  /// The requirements for OAuth credentials.
  final pulumi.Input<OAuthRequirements?>? oauth,

  /// Requirements for additional authentication providers.
  final pulumi.Input<List<AuthRequirement>?>? requirements,

  /// Selects the methods to which this rule applies. Refer to selector for syntax details.
  final pulumi.Input<String?>? selector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowWithoutCredential': ?allowWithoutCredential,
      'oauth':
          ?pulumi.Input.mapOptionalInputValue<
            OAuthRequirements,
            Map<String, dynamic>
          >(oauth, (value) => value.toMap()),
      'requirements':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthRequirement>,
            List<Map<String, dynamic>>
          >(
            requirements,
            (value) =>
                pulumi.Input.encodeList<AuthRequirement, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'selector': ?selector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowWithoutCredential: pulumi.decodeOptionalInput(
        map['allowWithoutCredential'],
        pulumi.decodeBool,
      ),
      oauth: pulumi.decodeOptionalObjectInput(
        map['oauth'],
        OAuthRequirements.fromMap,
      ),
      requirements: pulumi.decodeOptionalInput(
        map['requirements'],
        (value) => pulumi.decodeObjectList(value, AuthRequirement.fromMap),
      ),
      selector: pulumi.decodeOptionalInput(
        map['selector'],
        pulumi.decodeString,
      ),
    );
  }
}
