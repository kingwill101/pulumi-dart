// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_info_detail_response.dart';

/// Information about the client which invoked the test.
class const ClientInfoResponse({
  /// The list of detailed information about client.
  required final pulumi.Input<List<ClientInfoDetailResponse>> clientInfoDetails,

  /// Client name, such as gcloud.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientInfoDetails':
          pulumi.Input.mapInputValue<
            List<ClientInfoDetailResponse>,
            List<Map<String, dynamic>>
          >(
            clientInfoDetails,
            (value) =>
                pulumi.Input.encodeList<
                  ClientInfoDetailResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientInfoDetails: pulumi.decodeInput(
        map['clientInfoDetails'],
        (value) =>
            pulumi.decodeObjectList(value, ClientInfoDetailResponse.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
