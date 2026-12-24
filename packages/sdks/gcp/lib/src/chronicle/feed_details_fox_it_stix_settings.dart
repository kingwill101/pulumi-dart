// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_fox_it_stix_settings_authentication.dart';
import 'feed_details_fox_it_stix_settings_ssl.dart';

class const FeedDetailsFoxItStixSettings({
  /// Info for username and secret based authentication.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsFoxItStixSettingsAuthentication?>?
  authentication,

  /// Collection available at the poll service.
  final pulumi.Input<String?>? collection,

  /// TAXII poll service URI.
  final pulumi.Input<String?>? pollServiceUri,

  /// An SSL client certificate keypair.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsFoxItStixSettingsSsl?>? ssl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsFoxItStixSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'collection': ?collection,
      'pollServiceUri': ?pollServiceUri,
      'ssl':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsFoxItStixSettingsSsl,
            Map<String, dynamic>
          >(ssl, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsFoxItStixSettingsAuthentication.fromMap,
      ),
      collection: pulumi.decodeOptionalInput(
        map['collection'],
        pulumi.decodeString,
      ),
      pollServiceUri: pulumi.decodeOptionalInput(
        map['pollServiceUri'],
        pulumi.decodeString,
      ),
      ssl: pulumi.decodeOptionalObjectInput(
        map['ssl'],
        FeedDetailsFoxItStixSettingsSsl.fromMap,
      ),
    );
  }
}
