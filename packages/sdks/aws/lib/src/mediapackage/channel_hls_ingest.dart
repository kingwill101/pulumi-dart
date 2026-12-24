// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_hls_ingest_ingest_endpoint.dart';

class const ChannelHlsIngest({
  /// List of the ingest endpoints
  final pulumi.Input<List<ChannelHlsIngestIngestEndpoint>?>? ingestEndpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingestEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ChannelHlsIngestIngestEndpoint>,
            List<Map<String, dynamic>>
          >(
            ingestEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelHlsIngestIngestEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingestEndpoints: pulumi.decodeOptionalInput(
        map['ingestEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelHlsIngestIngestEndpoint.fromMap,
        ),
      ),
    );
  }
}
