// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_provider_response.dart';

/// Result data returned by listBotConnectionServiceProviders.
class const ListBotConnectionServiceProvidersResult({
  /// The link used to get the next page of bot service providers.
  final String? nextLink,

  /// Gets the list of bot service providers and their properties.
  final List<ServiceProviderResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ServiceProviderResponse,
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
        (value) =>
            pulumi.decodeObjectList(value, ServiceProviderResponse.fromMap),
      ),
    );
  }
}
