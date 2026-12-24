// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_settings_properties_response.dart';

/// Azure query for the update configuration.
class const AzureQueryPropertiesResponse({
  /// List of locations to scope the query to.
  final pulumi.Input<List<String>?>? locations,

  /// List of Subscription or Resource Group ARM Ids.
  final pulumi.Input<List<String>?>? scope,

  /// Tag settings for the VM.
  final pulumi.Input<TagSettingsPropertiesResponse?>? tagSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locations': ?locations,
      'scope': ?scope,
      'tagSettings':
          ?pulumi.Input.mapOptionalInputValue<
            TagSettingsPropertiesResponse,
            Map<String, dynamic>
          >(tagSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scope: pulumi.decodeOptionalInput(
        map['scope'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagSettings: pulumi.decodeOptionalObjectInput(
        map['tagSettings'],
        TagSettingsPropertiesResponse.fromMap,
      ),
    );
  }
}
