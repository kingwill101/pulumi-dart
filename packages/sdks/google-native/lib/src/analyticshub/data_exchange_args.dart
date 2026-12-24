// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sharing_environment_config.dart';

/// {@template pulumi_analyticshub_v1_data_exchange_args_doc}
/// The set of arguments for DataExchange.
/// {@endtemplate}
/// {@macro pulumi_analyticshub_v1_data_exchange_args_doc}
class const DataExchangeArgs({
  /// Required. The ID of the data exchange. Must contain only Unicode letters, numbers (0-9), underscores (_). Should not use characters that require URL-escaping, or characters outside of ASCII, spaces. Max length: 100 bytes.
  required final pulumi.Input<String> dataExchangeId,

  /// Optional. Description of the data exchange. The description must not contain Unicode non-characters as well as C0 and C1 control codes except tabs (HT), new lines (LF), carriage returns (CR), and page breaks (FF). Default value is an empty string. Max length: 2000 bytes.
  final pulumi.Input<String?>? description,

  /// Human-readable display name of the data exchange. The display name must contain only Unicode letters, numbers (0-9), underscores (_), dashes (-), spaces ( ), ampersands (&) and must not start or end with spaces. Default value is an empty string. Max length: 63 bytes.
  required final pulumi.Input<String> displayName,

  /// Optional. Documentation describing the data exchange.
  final pulumi.Input<String?>? documentation,

  /// Optional. Base64 encoded image representing the data exchange. Max Size: 3.0MiB Expected image dimensions are 512x512 pixels, however the API only performs validation on size of the encoded data. Note: For byte fields, the content of the fields are base64-encoded (which increases the size of the data by 33-36%) when using JSON on the wire.
  final pulumi.Input<String?>? icon,
  final pulumi.Input<String?>? location,

  /// Optional. Email or URL of the primary point of contact of the data exchange. Max Length: 1000 bytes.
  final pulumi.Input<String?>? primaryContact,
  final pulumi.Input<String?>? project,

  /// Optional. Configurable data sharing environment option for a data exchange.
  final pulumi.Input<SharingEnvironmentConfig?>? sharingEnvironmentConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataExchangeId': dataExchangeId,
      'description': ?description,
      'displayName': displayName,
      'documentation': ?documentation,
      'icon': ?icon,
      'location': ?location,
      'primaryContact': ?primaryContact,
      'project': ?project,
      'sharingEnvironmentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SharingEnvironmentConfig,
            Map<String, dynamic>
          >(sharingEnvironmentConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataExchangeId: pulumi.decodeInput(
        map['dataExchangeId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      documentation: pulumi.decodeOptionalInput(
        map['documentation'],
        pulumi.decodeString,
      ),
      icon: pulumi.decodeOptionalInput(map['icon'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      primaryContact: pulumi.decodeOptionalInput(
        map['primaryContact'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sharingEnvironmentConfig: pulumi.decodeOptionalObjectInput(
        map['sharingEnvironmentConfig'],
        SharingEnvironmentConfig.fromMap,
      ),
    );
  }
}
