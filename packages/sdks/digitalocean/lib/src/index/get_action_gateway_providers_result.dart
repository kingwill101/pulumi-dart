// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_action_gateway_providers_filter.dart';
import 'get_action_gateway_providers_provider.dart';
import 'get_action_gateway_providers_sort.dart';

/// Result data returned by getActionGatewayProviders.
class const GetActionGatewayProvidersResult({
  final List<GetActionGatewayProvidersFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of tool providers satisfying any `filter` and `sort` criteria. Each provider has the following attributes:
  final List<GetActionGatewayProvidersProvider>? providers,
  final List<GetActionGatewayProvidersSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetActionGatewayProvidersFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'providers': ?switch (providers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetActionGatewayProvidersProvider,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetActionGatewayProvidersSort,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetActionGatewayProvidersFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      providers: pulumi.decodeOptional(
        map['providers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetActionGatewayProvidersProvider.fromMap,
        ),
      ),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetActionGatewayProvidersSort.fromMap,
        ),
      ),
    );
  }
}
