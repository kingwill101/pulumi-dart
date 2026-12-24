// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'token_password_password1.dart';
import 'token_password_password2.dart';

/// {@template pulumi_containerservice_token_password_token_password_args_doc}
/// The set of arguments for TokenPassword.
/// {@endtemplate}
/// {@macro pulumi_containerservice_token_password_token_password_args_doc}
class const TokenPasswordArgs({
  /// The ID of the Container Registry Token that this Container Registry Token Password resides in. Changing this forces a new Container Registry Token Password to be created.
  required final pulumi.Input<String> containerRegistryTokenId,

  /// One `password` block as defined below.
  required final pulumi.Input<TokenPasswordPassword1> password1,

  /// One `password` block as defined below.
  final pulumi.Input<TokenPasswordPassword2?>? password2,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerRegistryTokenId': containerRegistryTokenId,
      'password1':
          pulumi.Input.mapInputValue<
            TokenPasswordPassword1,
            Map<String, dynamic>
          >(password1, (value) => value.toMap()),
      'password2':
          ?pulumi.Input.mapOptionalInputValue<
            TokenPasswordPassword2,
            Map<String, dynamic>
          >(password2, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerRegistryTokenId: pulumi.decodeInput(
        map['containerRegistryTokenId'],
        pulumi.decodeString,
      ),
      password1: pulumi.decodeObjectInput(
        map['password1'],
        TokenPasswordPassword1.fromMap,
      ),
      password2: pulumi.decodeOptionalObjectInput(
        map['password2'],
        TokenPasswordPassword2.fromMap,
      ),
    );
  }
}
