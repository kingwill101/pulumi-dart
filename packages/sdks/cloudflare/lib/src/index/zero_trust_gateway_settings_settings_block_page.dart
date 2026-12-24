// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustGatewaySettingsSettingsBlockPage({
  /// Specify the block page background color in `#rrggbb` format when the mode is customized*block*page.
  final pulumi.Input<String?>? backgroundColor,

  /// Specify whether to enable the custom block page.
  final pulumi.Input<bool?>? enabled,

  /// Specify the block page footer text when the mode is customized*block*page.
  final pulumi.Input<String?>? footerText,

  /// Specify the block page header text when the mode is customized*block*page.
  final pulumi.Input<String?>? headerText,

  /// Specify whether to append context to target*uri as query parameters. This applies only when the mode is redirect*uri.
  final pulumi.Input<bool?>? includeContext,

  /// Specify the full URL to the logo file when the mode is customized*block*page.
  final pulumi.Input<String?>? logoPath,

  /// Specify the admin email for users to contact when the mode is customized*block*page.
  final pulumi.Input<String?>? mailtoAddress,

  /// Specify the subject line for emails created from the block page when the mode is customized*block*page.
  final pulumi.Input<String?>? mailtoSubject,

  /// Specify whether to redirect users to a Cloudflare-hosted block page or a customer-provided URI.
  /// Available values: "", "customized*block*page", "redirectUri".
  final pulumi.Input<String?>? mode,

  /// Specify the block page title when the mode is customized*block*page.
  final pulumi.Input<String?>? name,

  /// Indicate that this setting was shared via the Orgs API and read only for the current account.
  final pulumi.Input<bool?>? readOnly,

  /// Indicate the account tag of the account that shared this setting.
  final pulumi.Input<String?>? sourceAccount,

  /// Specify whether to suppress detailed information at the bottom of the block page when the mode is customized*block*page.
  final pulumi.Input<bool?>? suppressFooter,

  /// Specify the URI to redirect users to when the mode is redirect_uri.
  final pulumi.Input<String?>? targetUri,

  /// Indicate the version number of the setting.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backgroundColor': ?backgroundColor,
      'enabled': ?enabled,
      'footerText': ?footerText,
      'headerText': ?headerText,
      'includeContext': ?includeContext,
      'logoPath': ?logoPath,
      'mailtoAddress': ?mailtoAddress,
      'mailtoSubject': ?mailtoSubject,
      'mode': ?mode,
      'name': ?name,
      'readOnly': ?readOnly,
      'sourceAccount': ?sourceAccount,
      'suppressFooter': ?suppressFooter,
      'targetUri': ?targetUri,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backgroundColor: pulumi.decodeOptionalInput(
        map['backgroundColor'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      footerText: pulumi.decodeOptionalInput(
        map['footerText'],
        pulumi.decodeString,
      ),
      headerText: pulumi.decodeOptionalInput(
        map['headerText'],
        pulumi.decodeString,
      ),
      includeContext: pulumi.decodeOptionalInput(
        map['includeContext'],
        pulumi.decodeBool,
      ),
      logoPath: pulumi.decodeOptionalInput(
        map['logoPath'],
        pulumi.decodeString,
      ),
      mailtoAddress: pulumi.decodeOptionalInput(
        map['mailtoAddress'],
        pulumi.decodeString,
      ),
      mailtoSubject: pulumi.decodeOptionalInput(
        map['mailtoSubject'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      sourceAccount: pulumi.decodeOptionalInput(
        map['sourceAccount'],
        pulumi.decodeString,
      ),
      suppressFooter: pulumi.decodeOptionalInput(
        map['suppressFooter'],
        pulumi.decodeBool,
      ),
      targetUri: pulumi.decodeOptionalInput(
        map['targetUri'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
