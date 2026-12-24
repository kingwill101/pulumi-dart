// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_info_detail.dart';

/// Information about the client which invoked the test.
class const ClientInfo({
  /// The list of detailed information about client.
  final pulumi.Input<List<ClientInfoDetail>?>? clientInfoDetails,

  /// Client name, such as gcloud.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientInfoDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClientInfoDetail>,
            List<Map<String, dynamic>>
          >(
            clientInfoDetails,
            (value) =>
                pulumi.Input.encodeList<ClientInfoDetail, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientInfoDetails: pulumi.decodeOptionalInput(
        map['clientInfoDetails'],
        (value) => pulumi.decodeObjectList(value, ClientInfoDetail.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
