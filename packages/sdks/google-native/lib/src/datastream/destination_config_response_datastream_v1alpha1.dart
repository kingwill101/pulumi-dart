// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gcs_destination_config_response_datastream_v1alpha1.dart';

/// The configuration of the stream destination.
class const DestinationConfigResponseDatastreamV1alpha1({
  /// Destination connection profile identifier.
  required final pulumi.Input<String> destinationConnectionProfileName,

  /// GCS destination configuration.
  required final pulumi.Input<GcsDestinationConfigResponseDatastreamV1alpha1>
  gcsDestinationConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationConnectionProfileName': destinationConnectionProfileName,
      'gcsDestinationConfig':
          pulumi.Input.mapInputValue<
            GcsDestinationConfigResponseDatastreamV1alpha1,
            Map<String, dynamic>
          >(gcsDestinationConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationConnectionProfileName: pulumi.decodeInput(
        map['destinationConnectionProfileName'],
        pulumi.decodeString,
      ),
      gcsDestinationConfig: pulumi.decodeObjectInput(
        map['gcsDestinationConfig'],
        GcsDestinationConfigResponseDatastreamV1alpha1.fromMap,
      ),
    );
  }
}
