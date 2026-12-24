// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connected_partner_resources_list_format_response.dart';

/// Result data returned by listConnectedPartnerResource.
class const ListConnectedPartnerResourceResult({
  /// Link to the next set of results, if any.
  final String? nextLink,

  /// Results of a list operation.
  final List<ConnectedPartnerResourcesListFormatResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ConnectedPartnerResourcesListFormatResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectedPartnerResourcesListFormatResponse.fromMap,
        ),
      ),
    );
  }
}
