// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sharing_environment_config_response.dart';

/// Result data returned by getDataExchange.
class const GetDataExchangeResult({
  /// Optional. Description of the data exchange. The description must not contain Unicode non-characters as well as C0 and C1 control codes except tabs (HT), new lines (LF), carriage returns (CR), and page breaks (FF). Default value is an empty string. Max length: 2000 bytes.
  final String? description,

  /// Human-readable display name of the data exchange. The display name must contain only Unicode letters, numbers (0-9), underscores (_), dashes (-), spaces ( ), ampersands (&) and must not start or end with spaces. Default value is an empty string. Max length: 63 bytes.
  final String? displayName,

  /// Optional. Documentation describing the data exchange.
  final String? documentation,

  /// Optional. Base64 encoded image representing the data exchange. Max Size: 3.0MiB Expected image dimensions are 512x512 pixels, however the API only performs validation on size of the encoded data. Note: For byte fields, the content of the fields are base64-encoded (which increases the size of the data by 33-36%) when using JSON on the wire.
  final String? icon,

  /// Number of listings contained in the data exchange.
  final int? listingCount,

  /// The resource name of the data exchange. e.g. `projects/myproject/locations/US/dataExchanges/123`.
  final String? name,

  /// Optional. Email or URL of the primary point of contact of the data exchange. Max Length: 1000 bytes.
  final String? primaryContact,

  /// Optional. Configurable data sharing environment option for a data exchange.
  final SharingEnvironmentConfigResponse? sharingEnvironmentConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'documentation': ?documentation,
      'icon': ?icon,
      'listingCount': ?listingCount,
      'name': ?name,
      'primaryContact': ?primaryContact,
      'sharingEnvironmentConfig': ?sharingEnvironmentConfig?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      documentation: pulumi.decodeOptional(
        map['documentation'],
        pulumi.decodeString,
      ),
      icon: pulumi.decodeOptional(map['icon'], pulumi.decodeString),
      listingCount: pulumi.decodeOptional(
        map['listingCount'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      primaryContact: pulumi.decodeOptional(
        map['primaryContact'],
        pulumi.decodeString,
      ),
      sharingEnvironmentConfig: pulumi.decodeNullableObject(
        map['sharingEnvironmentConfig'],
        SharingEnvironmentConfigResponse.fromMap,
      ),
    );
  }
}
