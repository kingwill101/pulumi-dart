// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allowed_ip_range_response.dart';

/// Network-level access control policy for the Airflow web server.
class const WebServerNetworkAccessControlResponse({
  /// A collection of allowed IP ranges with descriptions.
  required final pulumi.Input<List<AllowedIpRangeResponse>> allowedIpRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedIpRanges':
          pulumi.Input.mapInputValue<
            List<AllowedIpRangeResponse>,
            List<Map<String, dynamic>>
          >(
            allowedIpRanges,
            (value) =>
                pulumi.Input.encodeList<
                  AllowedIpRangeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedIpRanges: pulumi.decodeInput(
        map['allowedIpRanges'],
        (value) =>
            pulumi.decodeObjectList(value, AllowedIpRangeResponse.fromMap),
      ),
    );
  }
}
