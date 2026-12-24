// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allowed_ip_range.dart';

/// Network-level access control policy for the Airflow web server.
class const WebServerNetworkAccessControl({
  /// A collection of allowed IP ranges with descriptions.
  final pulumi.Input<List<AllowedIpRange>?>? allowedIpRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedIpRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<AllowedIpRange>,
            List<Map<String, dynamic>>
          >(
            allowedIpRanges,
            (value) =>
                pulumi.Input.encodeList<AllowedIpRange, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedIpRanges: pulumi.decodeOptionalInput(
        map['allowedIpRanges'],
        (value) => pulumi.decodeObjectList(value, AllowedIpRange.fromMap),
      ),
    );
  }
}
