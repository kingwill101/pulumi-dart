// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_resize_request_status_last_attempt_error_error_error_detail_help_link.dart';

class const RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailHelp({
  /// (Output)
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    List<RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailHelpLink>?
  >?
  links,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'links':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailHelpLink
            >,
            List<Map<String, dynamic>>
          >(
            links,
            (value) =>
                pulumi.Input.encodeList<
                  RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailHelpLink,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      links: pulumi.decodeOptionalInput(
        map['links'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailHelpLink
              .fromMap,
        ),
      ),
    );
  }
}
