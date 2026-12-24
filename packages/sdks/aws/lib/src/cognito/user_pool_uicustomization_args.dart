// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cognito_user_pool_uicustomization_user_pool_uicustomization_args_doc}
/// The set of arguments for UserPoolUICustomization.
/// {@endtemplate}
/// {@macro pulumi_cognito_user_pool_uicustomization_user_pool_uicustomization_args_doc}
class const UserPoolUICustomizationArgs({
  /// The client ID for the client app. Defaults to `ALL`. If `ALL` is specified, the `css` and/or `imageFile` settings will be used for every client that has no UI customization set previously.
  final pulumi.Input<String?>? clientId,

  /// The CSS values in the UI customization, provided as a String. At least one of `css` or `imageFile` is required.
  final pulumi.Input<String?>? css,

  /// The uploaded logo image for the UI customization, provided as a base64-encoded String. Drift detection is not possible for this argument. At least one of `css` or `imageFile` is required.
  final pulumi.Input<String?>? imageFile,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The user pool ID for the user pool.
  required final pulumi.Input<String> userPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'css': ?css,
      'imageFile': ?imageFile,
      'region': ?region,
      'userPoolId': userPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      css: pulumi.decodeOptionalInput(map['css'], pulumi.decodeString),
      imageFile: pulumi.decodeOptionalInput(
        map['imageFile'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      userPoolId: pulumi.decodeInput(map['userPoolId'], pulumi.decodeString),
    );
  }
}
