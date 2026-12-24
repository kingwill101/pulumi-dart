// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allowed_ip_range_response_composer_v1beta1.dart';

/// Network-level access control policy for the Airflow web server.
class const WebServerNetworkAccessControlResponseComposerV1beta1({
  /// A collection of allowed IP ranges with descriptions.
  required final pulumi.Input<List<AllowedIpRangeResponseComposerV1beta1>>
  allowedIpRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedIpRanges':
          pulumi.Input.mapInputValue<
            List<AllowedIpRangeResponseComposerV1beta1>,
            List<Map<String, dynamic>>
          >(
            allowedIpRanges,
            (value) =>
                pulumi.Input.encodeList<
                  AllowedIpRangeResponseComposerV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedIpRanges: pulumi.decodeInput(
        map['allowedIpRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          AllowedIpRangeResponseComposerV1beta1.fromMap,
        ),
      ),
    );
  }
}
