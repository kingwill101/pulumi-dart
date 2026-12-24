// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_seen_info_response.dart';

/// Data Type for App Seen
class const AppSeenDataResponse({
  /// array of appSeen
  required final pulumi.Input<List<AppSeenInfoResponse>> appSeenList,

  /// number of rows
  required final pulumi.Input<int> count,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appSeenList':
          pulumi.Input.mapInputValue<
            List<AppSeenInfoResponse>,
            List<Map<String, dynamic>>
          >(
            appSeenList,
            (value) =>
                pulumi.Input.encodeList<
                  AppSeenInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'count': count,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appSeenList: pulumi.decodeInput(
        map['appSeenList'],
        (value) => pulumi.decodeObjectList(value, AppSeenInfoResponse.fromMap),
      ),
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
    );
  }
}
