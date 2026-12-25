import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_user_args.dart';
import 'auth_user_password_hash.dart';
import 'auth_user_state.dart';

class AuthUser extends pulumi.CustomResource {
  /// The user ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> authUserId;

  /// The user creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The user email address.
  late final pulumi.Output<String?> email;

  /// Whether the user email is verified.
  late final pulumi.Output<bool> emailVerification;

  /// User labels.
  late final pulumi.Output<List<String>> labels;

  /// Whether the user must pass a second factor, such as an authenticator app or a verified email or phone, when signing in. When omitted, Terraform leaves it as it is and reports what the server holds, including a change the user makes from a client.
  late final pulumi.Output<bool> mfa;

  /// The user name.
  late final pulumi.Output<String> name;

  /// The user password. Not returned by the API, but stored in Terraform state. Prefer password_wo, which is never written to state at all.
  late final pulumi.Output<String?> password;

  /// Creates the user with a password hashed by another system, so the user keeps the password they had there; Appwrite checks it against the hash at sign-in. Requires email, and conflicts with password and password_wo. Used only when the user is created, and stored in Terraform state: Appwrite never returns the hash, and rehashes the password once the user signs in. Removing it changes nothing, and setting it on an imported user only records it. Changing this forces a new resource to be created.
  late final pulumi.Output<AuthUserPasswordHash?> passwordHash;

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The user password, as a write-only argument. Terraform reads it from the configuration during apply and never persists it. Change passwordWoVersion to apply a new password, since Terraform cannot detect a change in a value it does not store. Requires Terraform 1.11 or later.
  late final pulumi.Output<String?> passwordWo;

  /// Increment to apply a changed password_wo.
  late final pulumi.Output<int?> passwordWoVersion;

  /// The user phone number in E.164 format.
  late final pulumi.Output<String?> phone;

  /// Whether the user phone is verified.
  late final pulumi.Output<bool> phoneVerification;

  /// The user's preferences, as a JSON-encoded object. Use jsonencode to write it and jsondecode to read it. When omitted, Terraform leaves the preferences as they are and reports what the server holds, including what the user sets from a client. Setting it replaces the whole object. Appwrite does not accept an empty object, so preferences cannot be cleared once set: "{}" is rejected at plan time for a user that has preferences.
  late final pulumi.Output<String> prefs;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// Whether the user account is enabled. Defaults to true.
  late final pulumi.Output<bool> status;

  /// The user last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [AuthUser].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [AuthUser]. {@macro pulumi_index_auth_user_auth_user_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  AuthUser(
    String name, {
    AuthUserArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/authUser:AuthUser',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
         additionalSecretOutputs: const [
           'password',
           'passwordHash',
           'passwordWo',
         ],
       ) {
    authUserId = registerOutput<String>('authUserId');
    createdAt = registerOutput<String>('createdAt');
    email = registerOutput<String?>('email');
    emailVerification = registerOutput<bool>('emailVerification');
    labels = registerOutput<List<String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    mfa = registerOutput<bool>('mfa');
    this.name = registerOutput<String>('name');
    password = registerOutput<String?>('password', isSecret: true);
    passwordHash = registerOutput<AuthUserPasswordHash?>(
      'passwordHash',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, AuthUserPasswordHash.fromMap),
      isSecret: true,
    );
    passwordWo = registerOutput<String?>('passwordWo', isSecret: true);
    passwordWoVersion = registerOutput<int?>('passwordWoVersion');
    phone = registerOutput<String?>('phone');
    phoneVerification = registerOutput<bool>('phoneVerification');
    prefs = registerOutput<String>('prefs');
    projectId = registerOutput<String>('projectId');
    status = registerOutput<bool>('status');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [AuthUser] resource's state with the given [name] and [id].
  static AuthUser get(
    String name,
    pulumi.Input<String> id, {
    AuthUserState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return AuthUser._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  AuthUser._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/authUser:AuthUser',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    authUserId = registerOutput<String>('authUserId');
    createdAt = registerOutput<String>('createdAt');
    email = registerOutput<String?>('email');
    emailVerification = registerOutput<bool>('emailVerification');
    labels = registerOutput<List<String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    mfa = registerOutput<bool>('mfa');
    this.name = registerOutput<String>('name');
    password = registerOutput<String?>('password', isSecret: true);
    passwordHash = registerOutput<AuthUserPasswordHash?>(
      'passwordHash',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, AuthUserPasswordHash.fromMap),
      isSecret: true,
    );
    passwordWo = registerOutput<String?>('passwordWo', isSecret: true);
    passwordWoVersion = registerOutput<int?>('passwordWoVersion');
    phone = registerOutput<String?>('phone');
    phoneVerification = registerOutput<bool>('phoneVerification');
    prefs = registerOutput<String>('prefs');
    projectId = registerOutput<String>('projectId');
    status = registerOutput<bool>('status');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [AuthUser] resource.
  AuthUser.reference(String urn)
    : super(
        'appwrite:index/authUser:AuthUser',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const [
          'password',
          'passwordHash',
          'passwordWo',
        ],
        isResourceReference: true,
      ) {
    authUserId = registerOutput<String>('authUserId');
    createdAt = registerOutput<String>('createdAt');
    email = registerOutput<String?>('email');
    emailVerification = registerOutput<bool>('emailVerification');
    labels = registerOutput<List<String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    mfa = registerOutput<bool>('mfa');
    name = registerOutput<String>('name');
    password = registerOutput<String?>('password', isSecret: true);
    passwordHash = registerOutput<AuthUserPasswordHash?>(
      'passwordHash',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, AuthUserPasswordHash.fromMap),
      isSecret: true,
    );
    passwordWo = registerOutput<String?>('passwordWo', isSecret: true);
    passwordWoVersion = registerOutput<int?>('passwordWoVersion');
    phone = registerOutput<String?>('phone');
    phoneVerification = registerOutput<bool>('phoneVerification');
    prefs = registerOutput<String>('prefs');
    projectId = registerOutput<String>('projectId');
    status = registerOutput<bool>('status');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
