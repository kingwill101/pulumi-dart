// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_login_branding_asset.dart';

/// {@template pulumi_cognito_managed_login_branding_managed_login_branding_args_doc}
/// The set of arguments for ManagedLoginBranding.
/// {@endtemplate}
/// {@macro pulumi_cognito_managed_login_branding_managed_login_branding_args_doc}
class const ManagedLoginBrandingArgs({
  /// Image files to apply to roles like backgrounds, logos, and icons. See details below.
  final pulumi.Input<List<ManagedLoginBrandingAsset>?>? assets,

  /// App client that the branding style is for.
  required final pulumi.Input<String> clientId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// JSON document with the the settings to apply to the style.
  final pulumi.Input<String?>? settings,

  /// When `true`, applies the default branding style options.
  final pulumi.Input<bool?>? useCognitoProvidedValues,

  /// User pool the client belongs to.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> userPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedLoginBrandingAsset>,
            List<Map<String, dynamic>>
          >(
            assets,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedLoginBrandingAsset,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clientId': clientId,
      'region': ?region,
      'settings': ?settings,
      'useCognitoProvidedValues': ?useCognitoProvidedValues,
      'userPoolId': userPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assets: pulumi.decodeOptionalInput(
        map['assets'],
        (value) =>
            pulumi.decodeObjectList(value, ManagedLoginBrandingAsset.fromMap),
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      settings: pulumi.decodeOptionalInput(
        map['settings'],
        pulumi.decodeString,
      ),
      useCognitoProvidedValues: pulumi.decodeOptionalInput(
        map['useCognitoProvidedValues'],
        pulumi.decodeBool,
      ),
      userPoolId: pulumi.decodeInput(map['userPoolId'], pulumi.decodeString),
    );
  }
}
