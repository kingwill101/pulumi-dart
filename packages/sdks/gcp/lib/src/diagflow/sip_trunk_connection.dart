// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sip_trunk_connection_error_detail.dart';

class const SipTrunkConnection({
  /// (Output)
  /// Output only. The unique identifier of the connection.
  final pulumi.Input<String?>? connectionId,

  /// (Output)
  /// Output only. The error details of the connection.
  /// Structure is documented below.
  final pulumi.Input<List<SipTrunkConnectionErrorDetail>?>? errorDetails,

  /// (Output)
  /// Output only. The state of the connection.
  final pulumi.Input<String?>? state,

  /// (Output)
  /// Output only. The last update time of the connection.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionId': ?connectionId,
      'errorDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<SipTrunkConnectionErrorDetail>,
            List<Map<String, dynamic>>
          >(
            errorDetails,
            (value) =>
                pulumi.Input.encodeList<
                  SipTrunkConnectionErrorDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionId: pulumi.decodeOptionalInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      errorDetails: pulumi.decodeOptionalInput(
        map['errorDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          SipTrunkConnectionErrorDetail.fromMap,
        ),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
