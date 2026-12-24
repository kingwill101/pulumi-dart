// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'common_language_settings_destinations_item.dart';

/// Required information for every language.
class const CommonLanguageSettings({
  /// The destination where API teams want this client library to be published.
  final pulumi.Input<List<CommonLanguageSettingsDestinationsItem>?>?
  destinations,

  /// Link to automatically generated reference documentation. Example: https://cloud.google.com/nodejs/docs/reference/asset/latest
  final pulumi.Input<String?>? referenceDocsUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<CommonLanguageSettingsDestinationsItem>,
            List<String>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  CommonLanguageSettingsDestinationsItem,
                  String
                >(value, (value) => value.wireValue),
          ),
      'referenceDocsUri': ?referenceDocsUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeEnumList(
          value,
          CommonLanguageSettingsDestinationsItem.fromValue,
        ),
      ),
      referenceDocsUri: pulumi.decodeOptionalInput(
        map['referenceDocsUri'],
        pulumi.decodeString,
      ),
    );
  }
}
