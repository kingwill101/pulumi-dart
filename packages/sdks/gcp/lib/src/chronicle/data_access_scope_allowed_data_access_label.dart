// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_access_scope_allowed_data_access_label_ingestion_label.dart';

class const DataAccessScopeAllowedDataAccessLabel({
  /// The asset namespace configured in the forwarder
  /// of the customer's events.
  final pulumi.Input<String?>? assetNamespace,

  /// The name of the data access label.
  final pulumi.Input<String?>? dataAccessLabel,

  /// (Output)
  /// Output only. The display name of the label.
  /// Data access label and log types's name
  /// will match the display name of the resource.
  /// The asset namespace will match the namespace itself.
  /// The ingestion key value pair will match the key of the tuple.
  final pulumi.Input<String?>? displayName,

  /// Representation of an ingestion label type.
  /// Structure is documented below.
  final pulumi.Input<DataAccessScopeAllowedDataAccessLabelIngestionLabel?>?
  ingestionLabel,

  /// The name of the log type.
  final pulumi.Input<String?>? logType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetNamespace': ?assetNamespace,
      'dataAccessLabel': ?dataAccessLabel,
      'displayName': ?displayName,
      'ingestionLabel':
          ?pulumi.Input.mapOptionalInputValue<
            DataAccessScopeAllowedDataAccessLabelIngestionLabel,
            Map<String, dynamic>
          >(ingestionLabel, (value) => value.toMap()),
      'logType': ?logType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetNamespace: pulumi.decodeOptionalInput(
        map['assetNamespace'],
        pulumi.decodeString,
      ),
      dataAccessLabel: pulumi.decodeOptionalInput(
        map['dataAccessLabel'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      ingestionLabel: pulumi.decodeOptionalObjectInput(
        map['ingestionLabel'],
        DataAccessScopeAllowedDataAccessLabelIngestionLabel.fromMap,
      ),
      logType: pulumi.decodeOptionalInput(map['logType'], pulumi.decodeString),
    );
  }
}
