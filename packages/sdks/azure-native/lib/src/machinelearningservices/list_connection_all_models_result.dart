// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_model_properties_response.dart';

/// Result data returned by listConnectionAllModels.
class const ListConnectionAllModelsResult({
  /// The link to the next page constructed using the continuationToken.  If null, there are no additional pages.
  final String? nextLink,

  /// List of models.
  final List<EndpointModelPropertiesResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            EndpointModelPropertiesResponse,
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
          EndpointModelPropertiesResponse.fromMap,
        ),
      ),
    );
  }
}
