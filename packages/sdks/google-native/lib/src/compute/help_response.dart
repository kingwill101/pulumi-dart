// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'help_link_response.dart';

/// Provides links to documentation or for performing an out of band action. For example, if a quota check failed with an error indicating the calling project hasn't enabled the accessed service, this can contain a URL pointing directly to the right place in the developer console to flip the bit.
class const HelpResponse({
  /// URL(s) pointing to additional information on handling the current error.
  required final pulumi.Input<List<HelpLinkResponse>> links,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'links':
          pulumi.Input.mapInputValue<
            List<HelpLinkResponse>,
            List<Map<String, dynamic>>
          >(
            links,
            (value) =>
                pulumi.Input.encodeList<HelpLinkResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      links: pulumi.decodeInput(
        map['links'],
        (value) => pulumi.decodeObjectList(value, HelpLinkResponse.fromMap),
      ),
    );
  }
}
