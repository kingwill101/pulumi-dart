// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_custom_strength_options.dart';

/// The strength attributes for the password policy on the project.
class const GoogleCloudIdentitytoolkitAdminV2PasswordPolicyVersion({
  /// The custom strength options enforced by the password policy.
  final pulumi.Input<GoogleCloudIdentitytoolkitAdminV2CustomStrengthOptions?>?
  customStrengthOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customStrengthOptions':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2CustomStrengthOptions,
            Map<String, dynamic>
          >(customStrengthOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customStrengthOptions: pulumi.decodeOptionalObjectInput(
        map['customStrengthOptions'],
        GoogleCloudIdentitytoolkitAdminV2CustomStrengthOptions.fromMap,
      ),
    );
  }
}
