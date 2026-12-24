// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apple.dart';
import 'azure_active_directory.dart';
import 'azure_static_web_apps.dart';
import 'custom_open_id_connect_provider_v1.dart';
import 'facebook.dart';
import 'git_hub.dart';
import 'google.dart';
import 'legacy_microsoft_account.dart';
import 'twitter.dart';

/// The configuration settings of each of the identity providers used to configure App Service Authentication/Authorization.
class const IdentityProvidersV1({
  /// The configuration settings of the Apple provider.
  final pulumi.Input<Apple?>? apple,

  /// The configuration settings of the Azure Active directory provider.
  final pulumi.Input<AzureActiveDirectory?>? azureActiveDirectory,

  /// The configuration settings of the Azure Static Web Apps provider.
  final pulumi.Input<AzureStaticWebApps?>? azureStaticWebApps,

  /// The map of the name of the alias of each custom Open ID Connect provider to the
  /// configuration settings of the custom Open ID Connect provider.
  final pulumi.Input<Map<String, CustomOpenIdConnectProviderV1>?>?
  customOpenIdConnectProviders,

  /// The configuration settings of the Facebook provider.
  final pulumi.Input<Facebook?>? facebook,

  /// The configuration settings of the GitHub provider.
  final pulumi.Input<GitHub?>? gitHub,

  /// The configuration settings of the Google provider.
  final pulumi.Input<Google?>? google,

  /// The configuration settings of the legacy Microsoft Account provider.
  final pulumi.Input<LegacyMicrosoftAccount?>? legacyMicrosoftAccount,

  /// The configuration settings of the Twitter provider.
  final pulumi.Input<Twitter?>? twitter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apple': ?pulumi.Input.mapOptionalInputValue<Apple, Map<String, dynamic>>(
        apple,
        (value) => value.toMap(),
      ),
      'azureActiveDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            AzureActiveDirectory,
            Map<String, dynamic>
          >(azureActiveDirectory, (value) => value.toMap()),
      'azureStaticWebApps':
          ?pulumi.Input.mapOptionalInputValue<
            AzureStaticWebApps,
            Map<String, dynamic>
          >(azureStaticWebApps, (value) => value.toMap()),
      'customOpenIdConnectProviders':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, CustomOpenIdConnectProviderV1>,
            Map<String, Map<String, dynamic>>
          >(
            customOpenIdConnectProviders,
            (value) =>
                pulumi.Input.encodeMapValues<
                  CustomOpenIdConnectProviderV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'facebook':
          ?pulumi.Input.mapOptionalInputValue<Facebook, Map<String, dynamic>>(
            facebook,
            (value) => value.toMap(),
          ),
      'gitHub':
          ?pulumi.Input.mapOptionalInputValue<GitHub, Map<String, dynamic>>(
            gitHub,
            (value) => value.toMap(),
          ),
      'google':
          ?pulumi.Input.mapOptionalInputValue<Google, Map<String, dynamic>>(
            google,
            (value) => value.toMap(),
          ),
      'legacyMicrosoftAccount':
          ?pulumi.Input.mapOptionalInputValue<
            LegacyMicrosoftAccount,
            Map<String, dynamic>
          >(legacyMicrosoftAccount, (value) => value.toMap()),
      'twitter':
          ?pulumi.Input.mapOptionalInputValue<Twitter, Map<String, dynamic>>(
            twitter,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apple: pulumi.decodeOptionalObjectInput(map['apple'], Apple.fromMap),
      azureActiveDirectory: pulumi.decodeOptionalObjectInput(
        map['azureActiveDirectory'],
        AzureActiveDirectory.fromMap,
      ),
      azureStaticWebApps: pulumi.decodeOptionalObjectInput(
        map['azureStaticWebApps'],
        AzureStaticWebApps.fromMap,
      ),
      customOpenIdConnectProviders: pulumi.decodeOptionalInput(
        map['customOpenIdConnectProviders'],
        (value) => pulumi.decodeObjectMap(
          value,
          CustomOpenIdConnectProviderV1.fromMap,
        ),
      ),
      facebook: pulumi.decodeOptionalObjectInput(
        map['facebook'],
        Facebook.fromMap,
      ),
      gitHub: pulumi.decodeOptionalObjectInput(map['gitHub'], GitHub.fromMap),
      google: pulumi.decodeOptionalObjectInput(map['google'], Google.fromMap),
      legacyMicrosoftAccount: pulumi.decodeOptionalObjectInput(
        map['legacyMicrosoftAccount'],
        LegacyMicrosoftAccount.fromMap,
      ),
      twitter: pulumi.decodeOptionalObjectInput(
        map['twitter'],
        Twitter.fromMap,
      ),
    );
  }
}
