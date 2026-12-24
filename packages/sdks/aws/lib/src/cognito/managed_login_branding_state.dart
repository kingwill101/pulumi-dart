// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_login_branding_asset.dart';

/// Input properties used for looking up and filtering ManagedLoginBranding resources.
class const ManagedLoginBrandingState({
  /// Image files to apply to roles like backgrounds, logos, and icons. See details below.
  final pulumi.Input<List<ManagedLoginBrandingAsset>?>? assets,

  /// App client that the branding style is for.
  final pulumi.Input<String?>? clientId,

  /// ID of the managed login branding style.
  final pulumi.Input<String?>? managedLoginBrandingId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// JSON document with the the settings to apply to the style.
  final pulumi.Input<String?>? settings,

  /// Settings including Amazon Cognito defaults.
  final pulumi.Input<String?>? settingsAll,

  /// When `true`, applies the default branding style options.
  final pulumi.Input<bool?>? useCognitoProvidedValues,

  /// User pool the client belongs to.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? userPoolId,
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
      'clientId': ?clientId,
      'managedLoginBrandingId': ?managedLoginBrandingId,
      'region': ?region,
      'settings': ?settings,
      'settingsAll': ?settingsAll,
      'useCognitoProvidedValues': ?useCognitoProvidedValues,
      'userPoolId': ?userPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assets: pulumi.decodeOptionalInput(
        map['assets'],
        (value) =>
            pulumi.decodeObjectList(value, ManagedLoginBrandingAsset.fromMap),
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      managedLoginBrandingId: pulumi.decodeOptionalInput(
        map['managedLoginBrandingId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      settings: pulumi.decodeOptionalInput(
        map['settings'],
        pulumi.decodeString,
      ),
      settingsAll: pulumi.decodeOptionalInput(
        map['settingsAll'],
        pulumi.decodeString,
      ),
      useCognitoProvidedValues: pulumi.decodeOptionalInput(
        map['useCognitoProvidedValues'],
        pulumi.decodeBool,
      ),
      userPoolId: pulumi.decodeOptionalInput(
        map['userPoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
