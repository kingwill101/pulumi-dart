// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WidgetConfigAccessSettings({
  /// Whether public unauthenticated access is allowed.
  final pulumi.Input<bool?>? allowPublicAccess,

  /// List of domains that are allowed to integrate the search widget.
  final pulumi.Input<List<String>?>? allowlistedDomains,

  /// Whether web app access is enabled.
  final pulumi.Input<bool?>? enableWebApp,

  /// Language code for user interface. Use language tags defined by
  /// [BCP47](https://www.rfc-editor.org/rfc/bcp/bcp47.txt). If unset, the
  /// default language code is "en-US".
  final pulumi.Input<String?>? languageCode,

  /// The workforce identity pool provider used to access the widget.
  final pulumi.Input<String?>? workforceIdentityPoolProvider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowPublicAccess': ?allowPublicAccess,
      'allowlistedDomains': ?allowlistedDomains,
      'enableWebApp': ?enableWebApp,
      'languageCode': ?languageCode,
      'workforceIdentityPoolProvider': ?workforceIdentityPoolProvider,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowPublicAccess: pulumi.decodeOptionalInput(
        map['allowPublicAccess'],
        pulumi.decodeBool,
      ),
      allowlistedDomains: pulumi.decodeOptionalInput(
        map['allowlistedDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enableWebApp: pulumi.decodeOptionalInput(
        map['enableWebApp'],
        pulumi.decodeBool,
      ),
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      workforceIdentityPoolProvider: pulumi.decodeOptionalInput(
        map['workforceIdentityPoolProvider'],
        pulumi.decodeString,
      ),
    );
  }
}
