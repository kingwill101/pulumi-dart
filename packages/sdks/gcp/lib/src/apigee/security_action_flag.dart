// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_action_flag_header.dart';

class const SecurityActionFlag({
  /// A list of HTTP headers to be sent to the target in case of a FLAG SecurityAction.
  /// Limit 5 headers per SecurityAction.
  /// At least one is mandatory.
  /// Structure is documented below.
  final pulumi.Input<List<SecurityActionFlagHeader>?>? headers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityActionFlagHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityActionFlagHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) =>
            pulumi.decodeObjectList(value, SecurityActionFlagHeader.fromMap),
      ),
    );
  }
}
