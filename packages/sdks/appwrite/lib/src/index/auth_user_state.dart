import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_user_password_hash.dart';

/// Input properties used for looking up and filtering AuthUser resources.
class const AuthUserState({
  /// The user ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? authUserId,

  /// The user creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The user email address.
  final pulumi.Input<String?>? email,

  /// Whether the user email is verified.
  final pulumi.Input<bool?>? emailVerification,

  /// User labels.
  final pulumi.Input<List<String>?>? labels,

  /// Whether the user must pass a second factor, such as an authenticator app or a verified email or phone, when signing in. When omitted, Terraform leaves it as it is and reports what the server holds, including a change the user makes from a client.
  final pulumi.Input<bool?>? mfa,

  /// The user name.
  final pulumi.Input<String?>? name,

  /// The user password. Not returned by the API, but stored in Terraform state. Prefer password_wo, which is never written to state at all.
  final pulumi.Input<String?>? password,

  /// Creates the user with a password hashed by another system, so the user keeps the password they had there; Appwrite checks it against the hash at sign-in. Requires email, and conflicts with password and password_wo. Used only when the user is created, and stored in Terraform state: Appwrite never returns the hash, and rehashes the password once the user signs in. Removing it changes nothing, and setting it on an imported user only records it. Changing this forces a new resource to be created.
  final pulumi.Input<AuthUserPasswordHash?>? passwordHash,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The user password, as a write-only argument. Terraform reads it from the configuration during apply and never persists it. Change passwordWoVersion to apply a new password, since Terraform cannot detect a change in a value it does not store. Requires Terraform 1.11 or later.
  final pulumi.Input<String?>? passwordWo,

  /// Increment to apply a changed password_wo.
  final pulumi.Input<int?>? passwordWoVersion,

  /// The user phone number in E.164 format.
  final pulumi.Input<String?>? phone,

  /// Whether the user phone is verified.
  final pulumi.Input<bool?>? phoneVerification,

  /// The user's preferences, as a JSON-encoded object. Use jsonencode to write it and jsondecode to read it. When omitted, Terraform leaves the preferences as they are and reports what the server holds, including what the user sets from a client. Setting it replaces the whole object. Appwrite does not accept an empty object, so preferences cannot be cleared once set: "{}" is rejected at plan time for a user that has preferences.
  final pulumi.Input<String?>? prefs,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// Whether the user account is enabled. Defaults to true.
  final pulumi.Input<bool?>? status,

  /// The user last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authUserId': ?authUserId,
      'createdAt': ?createdAt,
      'email': ?email,
      'emailVerification': ?emailVerification,
      'labels': ?labels,
      'mfa': ?mfa,
      'name': ?name,
      'password': ?password,
      'passwordHash':
          ?pulumi.Input.mapOptionalInputValue<
            AuthUserPasswordHash,
            Map<String, dynamic>
          >(passwordHash, (value) => value.toMap()),
      'passwordWo': ?passwordWo,
      'passwordWoVersion': ?passwordWoVersion,
      'phone': ?phone,
      'phoneVerification': ?phoneVerification,
      'prefs': ?prefs,
      'projectId': ?projectId,
      'status': ?status,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authUserId: pulumi.decodeOptionalInput(
        map['authUserId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      emailVerification: pulumi.decodeOptionalInput(
        map['emailVerification'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mfa: pulumi.decodeOptionalInput(map['mfa'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      passwordHash: pulumi.decodeOptionalObjectInput(
        map['passwordHash'],
        AuthUserPasswordHash.fromMap,
      ),
      passwordWo: pulumi.decodeOptionalInput(
        map['passwordWo'],
        pulumi.decodeString,
      ),
      passwordWoVersion: pulumi.decodeOptionalInput(
        map['passwordWoVersion'],
        pulumi.decodeInt,
      ),
      phone: pulumi.decodeOptionalInput(map['phone'], pulumi.decodeString),
      phoneVerification: pulumi.decodeOptionalInput(
        map['phoneVerification'],
        pulumi.decodeBool,
      ),
      prefs: pulumi.decodeOptionalInput(map['prefs'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeBool),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
