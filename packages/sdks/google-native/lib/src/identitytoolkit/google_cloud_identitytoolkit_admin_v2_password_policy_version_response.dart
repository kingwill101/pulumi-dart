// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_custom_strength_options_response.dart';

/// The strength attributes for the password policy on the project.
class const GoogleCloudIdentitytoolkitAdminV2PasswordPolicyVersionResponse({
  /// The custom strength options enforced by the password policy.
  required final pulumi.Input<
    GoogleCloudIdentitytoolkitAdminV2CustomStrengthOptionsResponse
  >
  customStrengthOptions,

  /// schema version number for the password policy
  required final pulumi.Input<int> schemaVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customStrengthOptions':
          pulumi.Input.mapInputValue<
            GoogleCloudIdentitytoolkitAdminV2CustomStrengthOptionsResponse,
            Map<String, dynamic>
          >(customStrengthOptions, (value) => value.toMap()),
      'schemaVersion': schemaVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customStrengthOptions: pulumi.decodeObjectInput(
        map['customStrengthOptions'],
        GoogleCloudIdentitytoolkitAdminV2CustomStrengthOptionsResponse.fromMap,
      ),
      schemaVersion: pulumi.decodeInput(map['schemaVersion'], pulumi.decodeInt),
    );
  }
}
