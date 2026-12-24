// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'big_query_destination_config.dart';
import 'gcs_destination_config.dart';

/// The configuration of the stream destination.
class const DestinationConfig({
  /// BigQuery destination configuration.
  final pulumi.Input<BigQueryDestinationConfig?>? bigqueryDestinationConfig,

  /// Destination connection profile resource. Format: `projects/{project}/locations/{location}/connectionProfiles/{name}`
  required final pulumi.Input<String> destinationConnectionProfile,

  /// A configuration for how data should be loaded to Cloud Storage.
  final pulumi.Input<GcsDestinationConfig?>? gcsDestinationConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryDestinationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BigQueryDestinationConfig,
            Map<String, dynamic>
          >(bigqueryDestinationConfig, (value) => value.toMap()),
      'destinationConnectionProfile': destinationConnectionProfile,
      'gcsDestinationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GcsDestinationConfig,
            Map<String, dynamic>
          >(gcsDestinationConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryDestinationConfig: pulumi.decodeOptionalObjectInput(
        map['bigqueryDestinationConfig'],
        BigQueryDestinationConfig.fromMap,
      ),
      destinationConnectionProfile: pulumi.decodeInput(
        map['destinationConnectionProfile'],
        pulumi.decodeString,
      ),
      gcsDestinationConfig: pulumi.decodeOptionalObjectInput(
        map['gcsDestinationConfig'],
        GcsDestinationConfig.fromMap,
      ),
    );
  }
}
