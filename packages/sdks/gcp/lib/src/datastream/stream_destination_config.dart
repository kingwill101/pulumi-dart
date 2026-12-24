// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_destination_config_bigquery_destination_config.dart';
import 'stream_destination_config_gcs_destination_config.dart';

class const StreamDestinationConfig({
  /// A configuration for how data should be loaded to Google BigQuery.
  /// Structure is documented below.
  final pulumi.Input<StreamDestinationConfigBigqueryDestinationConfig?>?
  bigqueryDestinationConfig,

  /// Destination connection profile resource. Format: projects/{project}/locations/{location}/connectionProfiles/{name}
  required final pulumi.Input<String> destinationConnectionProfile,

  /// A configuration for how data should be loaded to Cloud Storage.
  /// Structure is documented below.
  final pulumi.Input<StreamDestinationConfigGcsDestinationConfig?>?
  gcsDestinationConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryDestinationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            StreamDestinationConfigBigqueryDestinationConfig,
            Map<String, dynamic>
          >(bigqueryDestinationConfig, (value) => value.toMap()),
      'destinationConnectionProfile': destinationConnectionProfile,
      'gcsDestinationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            StreamDestinationConfigGcsDestinationConfig,
            Map<String, dynamic>
          >(gcsDestinationConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryDestinationConfig: pulumi.decodeOptionalObjectInput(
        map['bigqueryDestinationConfig'],
        StreamDestinationConfigBigqueryDestinationConfig.fromMap,
      ),
      destinationConnectionProfile: pulumi.decodeInput(
        map['destinationConnectionProfile'],
        pulumi.decodeString,
      ),
      gcsDestinationConfig: pulumi.decodeOptionalObjectInput(
        map['gcsDestinationConfig'],
        StreamDestinationConfigGcsDestinationConfig.fromMap,
      ),
    );
  }
}
