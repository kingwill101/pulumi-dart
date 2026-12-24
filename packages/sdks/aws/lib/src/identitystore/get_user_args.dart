// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_alternate_identifier.dart';

/// {@template pulumi_identitystore_get_user_get_user_args_doc}
/// Arguments for getUser.
/// {@endtemplate}
/// {@macro pulumi_identitystore_get_user_get_user_args_doc}
class const GetUserArgs({
  /// A unique identifier for a user or group that is not the primary identifier. Conflicts with `userId` and `filter`. Detailed below.
  final pulumi.Input<GetUserAlternateIdentifier?>? alternateIdentifier,

  /// Identity Store ID associated with the Single Sign-On Instance.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> identityStoreId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The identifier for a user in the Identity Store.
  ///
  /// &gt; Exactly one of the above arguments must be provided. Passing both `filter` and `userId` is allowed for backwards compatibility.
  final pulumi.Input<String?>? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alternateIdentifier':
          ?pulumi.Input.mapOptionalInputValue<
            GetUserAlternateIdentifier,
            Map<String, dynamic>
          >(alternateIdentifier, (value) => value.toMap()),
      'identityStoreId': identityStoreId,
      'region': ?region,
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alternateIdentifier: pulumi.decodeOptionalObjectInput(
        map['alternateIdentifier'],
        GetUserAlternateIdentifier.fromMap,
      ),
      identityStoreId: pulumi.decodeInput(
        map['identityStoreId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
    );
  }
}
