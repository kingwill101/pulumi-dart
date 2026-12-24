// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_providers_application_provider.dart';

/// Result data returned by getApplicationProviders.
class const GetApplicationProvidersResult({
  /// A list of application providers available in the current region. See `applicationProviders` below.
  final List<GetApplicationProvidersApplicationProvider>? applicationProviders,

  /// AWS region.
  final String? id,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationProviders': ?switch (applicationProviders) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationProvidersApplicationProvider,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationProviders: pulumi.decodeOptional(
        map['applicationProviders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationProvidersApplicationProvider.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
