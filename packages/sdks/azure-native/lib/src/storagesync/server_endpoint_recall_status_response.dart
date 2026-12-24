// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_endpoint_recall_error_response.dart';

/// Server endpoint recall status object.
class const ServerEndpointRecallStatusResponse({
  /// Last updated timestamp
  required final pulumi.Input<String> lastUpdatedTimestamp,

  /// Array of recall errors
  required final pulumi.Input<List<ServerEndpointRecallErrorResponse>>
  recallErrors,

  /// Total count of recall errors.
  required final pulumi.Input<double> totalRecallErrorsCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastUpdatedTimestamp': lastUpdatedTimestamp,
      'recallErrors':
          pulumi.Input.mapInputValue<
            List<ServerEndpointRecallErrorResponse>,
            List<Map<String, dynamic>>
          >(
            recallErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ServerEndpointRecallErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'totalRecallErrorsCount': totalRecallErrorsCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastUpdatedTimestamp: pulumi.decodeInput(
        map['lastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
      recallErrors: pulumi.decodeInput(
        map['recallErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          ServerEndpointRecallErrorResponse.fromMap,
        ),
      ),
      totalRecallErrorsCount: pulumi.decodeInput(
        map['totalRecallErrorsCount'],
        pulumi.decodeNumber,
      ),
    );
  }
}
