// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'big_query_destination_config_response.dart';
import 'gcs_destination_config_response.dart';

/// The configuration of the stream destination.
class const DestinationConfigResponse({
  /// BigQuery destination configuration.
  required final pulumi.Input<BigQueryDestinationConfigResponse>
  bigqueryDestinationConfig,

  /// Destination connection profile resource. Format: `projects/{project}/locations/{location}/connectionProfiles/{name}`
  required final pulumi.Input<String> destinationConnectionProfile,

  /// A configuration for how data should be loaded to Cloud Storage.
  required final pulumi.Input<GcsDestinationConfigResponse>
  gcsDestinationConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryDestinationConfig':
          pulumi.Input.mapInputValue<
            BigQueryDestinationConfigResponse,
            Map<String, dynamic>
          >(bigqueryDestinationConfig, (value) => value.toMap()),
      'destinationConnectionProfile': destinationConnectionProfile,
      'gcsDestinationConfig':
          pulumi.Input.mapInputValue<
            GcsDestinationConfigResponse,
            Map<String, dynamic>
          >(gcsDestinationConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryDestinationConfig: pulumi.decodeObjectInput(
        map['bigqueryDestinationConfig'],
        BigQueryDestinationConfigResponse.fromMap,
      ),
      destinationConnectionProfile: pulumi.decodeInput(
        map['destinationConnectionProfile'],
        pulumi.decodeString,
      ),
      gcsDestinationConfig: pulumi.decodeObjectInput(
        map['gcsDestinationConfig'],
        GcsDestinationConfigResponse.fromMap,
      ),
    );
  }
}
