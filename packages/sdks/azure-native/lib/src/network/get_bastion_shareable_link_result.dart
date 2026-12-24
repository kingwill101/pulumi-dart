// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bastion_shareable_link_response.dart';

/// Result data returned by getBastionShareableLink.
class const GetBastionShareableLinkResult({
  /// The URL to get the next set of results.
  final String? nextLink,

  /// List of Bastion Shareable Links for the request.
  final List<BastionShareableLinkResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            BastionShareableLinkResponse,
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
          BastionShareableLinkResponse.fromMap,
        ),
      ),
    );
  }
}
