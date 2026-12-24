// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edge_cache_origin_origin_override_action_header_action_request_headers_to_add.dart';

class const EdgeCacheOriginOriginOverrideActionHeaderAction({
  /// Describes a header to add.
  /// You may add a maximum of 25 request headers.
  /// Structure is documented below.
  final pulumi.Input<
    List<EdgeCacheOriginOriginOverrideActionHeaderActionRequestHeadersToAdd>?
  >?
  requestHeadersToAdds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestHeadersToAdds':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              EdgeCacheOriginOriginOverrideActionHeaderActionRequestHeadersToAdd
            >,
            List<Map<String, dynamic>>
          >(
            requestHeadersToAdds,
            (value) =>
                pulumi.Input.encodeList<
                  EdgeCacheOriginOriginOverrideActionHeaderActionRequestHeadersToAdd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestHeadersToAdds: pulumi.decodeOptionalInput(
        map['requestHeadersToAdds'],
        (value) => pulumi.decodeObjectList(
          value,
          EdgeCacheOriginOriginOverrideActionHeaderActionRequestHeadersToAdd
              .fromMap,
        ),
      ),
    );
  }
}
