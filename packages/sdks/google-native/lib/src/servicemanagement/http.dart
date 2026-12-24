// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_rule.dart';

/// Defines the HTTP configuration for an API service. It contains a list of HttpRule, each specifying the mapping of an RPC method to one or more HTTP REST API methods.
class const Http({
  /// When set to true, URL path parameters will be fully URI-decoded except in cases of single segment matches in reserved expansion, where "%2F" will be left encoded. The default behavior is to not decode RFC 6570 reserved characters in multi segment matches.
  final pulumi.Input<bool?>? fullyDecodeReservedExpansion,

  /// A list of HTTP configuration rules that apply to individual API methods. **NOTE:** All service configuration rules follow "last one wins" order.
  final pulumi.Input<List<HttpRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fullyDecodeReservedExpansion': ?fullyDecodeReservedExpansion,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<HttpRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) => pulumi.Input.encodeList<HttpRule, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fullyDecodeReservedExpansion: pulumi.decodeOptionalInput(
        map['fullyDecodeReservedExpansion'],
        pulumi.decodeBool,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, HttpRule.fromMap),
      ),
    );
  }
}
