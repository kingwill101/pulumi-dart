// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'destination_response.dart';

/// Definition of DataExport
class const DataExportResponse({
  /// The place to store the data for an analysis. Specifies information about where to publish analysis or configuration results for an Amazon S3 bucket.
  final pulumi.Input<DestinationResponse?>? destination,

  /// The version of the output schema to use when exporting data. Must be ``V_1``.
  final pulumi.Input<String?>? outputSchemaVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          ?pulumi.Input.mapOptionalInputValue<
            DestinationResponse,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'outputSchemaVersion': ?outputSchemaVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalObjectInput(
        map['destination'],
        DestinationResponse.fromMap,
      ),
      outputSchemaVersion: pulumi.decodeOptionalInput(
        map['outputSchemaVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
