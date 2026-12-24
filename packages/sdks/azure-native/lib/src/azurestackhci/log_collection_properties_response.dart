// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_collection_session_response.dart';

/// Log Collection properties of the cluster.
class const LogCollectionPropertiesResponse({
  /// From DateTimeStamp from when logs need to be connected
  required final pulumi.Input<String> fromDate,

  /// Recent DateTimeStamp where logs are successfully generated
  required final pulumi.Input<String> lastLogGenerated,
  required final pulumi.Input<List<LogCollectionSessionResponse>>
  logCollectionSessionDetails,

  /// To DateTimeStamp till when logs need to be connected
  required final pulumi.Input<String> toDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fromDate': fromDate,
      'lastLogGenerated': lastLogGenerated,
      'logCollectionSessionDetails':
          pulumi.Input.mapInputValue<
            List<LogCollectionSessionResponse>,
            List<Map<String, dynamic>>
          >(
            logCollectionSessionDetails,
            (value) =>
                pulumi.Input.encodeList<
                  LogCollectionSessionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'toDate': toDate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fromDate: pulumi.decodeInput(map['fromDate'], pulumi.decodeString),
      lastLogGenerated: pulumi.decodeInput(
        map['lastLogGenerated'],
        pulumi.decodeString,
      ),
      logCollectionSessionDetails: pulumi.decodeInput(
        map['logCollectionSessionDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          LogCollectionSessionResponse.fromMap,
        ),
      ),
      toDate: pulumi.decodeInput(map['toDate'], pulumi.decodeString),
    );
  }
}
