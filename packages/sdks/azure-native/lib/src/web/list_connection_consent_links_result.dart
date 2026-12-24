// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'consent_link_definition_response.dart';

/// Result data returned by listConnectionConsentLinks.
class const ListConnectionConsentLinksResult({
  /// Collection of resources
  final List<ConsentLinkDefinitionResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ConsentLinkDefinitionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          ConsentLinkDefinitionResponse.fromMap,
        ),
      ),
    );
  }
}
