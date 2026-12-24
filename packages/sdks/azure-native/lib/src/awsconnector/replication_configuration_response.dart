// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_destination_response.dart';

/// Definition of ReplicationConfiguration
class const ReplicationConfigurationResponse({
  /// An array of destination objects. Only one destination object is supported.
  final pulumi.Input<List<ReplicationDestinationResponse>?>? destinations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReplicationDestinationResponse>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  ReplicationDestinationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          ReplicationDestinationResponse.fromMap,
        ),
      ),
    );
  }
}
