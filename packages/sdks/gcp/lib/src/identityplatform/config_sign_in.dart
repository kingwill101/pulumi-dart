// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_sign_in_anonymous.dart';
import 'config_sign_in_email.dart';
import 'config_sign_in_hash_config.dart';
import 'config_sign_in_phone_number.dart';

class const ConfigSignIn({
  /// Whether to allow more than one account to have the same email.
  final pulumi.Input<bool?>? allowDuplicateEmails,

  /// Configuration options related to authenticating an anonymous user.
  /// Structure is documented below.
  final pulumi.Input<ConfigSignInAnonymous?>? anonymous,

  /// Configuration options related to authenticating a user by their email address.
  /// Structure is documented below.
  final pulumi.Input<ConfigSignInEmail?>? email,

  /// (Output)
  /// Output only. Hash config information.
  /// Structure is documented below.
  final pulumi.Input<List<ConfigSignInHashConfig>?>? hashConfigs,

  /// Configuration options related to authenticated a user by their phone number.
  /// Structure is documented below.
  final pulumi.Input<ConfigSignInPhoneNumber?>? phoneNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowDuplicateEmails': ?allowDuplicateEmails,
      'anonymous':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigSignInAnonymous,
            Map<String, dynamic>
          >(anonymous, (value) => value.toMap()),
      'email':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigSignInEmail,
            Map<String, dynamic>
          >(email, (value) => value.toMap()),
      'hashConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigSignInHashConfig>,
            List<Map<String, dynamic>>
          >(
            hashConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigSignInHashConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'phoneNumber':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigSignInPhoneNumber,
            Map<String, dynamic>
          >(phoneNumber, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowDuplicateEmails: pulumi.decodeOptionalInput(
        map['allowDuplicateEmails'],
        pulumi.decodeBool,
      ),
      anonymous: pulumi.decodeOptionalObjectInput(
        map['anonymous'],
        ConfigSignInAnonymous.fromMap,
      ),
      email: pulumi.decodeOptionalObjectInput(
        map['email'],
        ConfigSignInEmail.fromMap,
      ),
      hashConfigs: pulumi.decodeOptionalInput(
        map['hashConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, ConfigSignInHashConfig.fromMap),
      ),
      phoneNumber: pulumi.decodeOptionalObjectInput(
        map['phoneNumber'],
        ConfigSignInPhoneNumber.fromMap,
      ),
    );
  }
}
