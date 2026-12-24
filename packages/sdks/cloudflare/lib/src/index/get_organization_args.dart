// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_organization_filter.dart';

/// {@template pulumi_index_get_organization_get_organization_args_doc}
/// Arguments for getOrganization.
/// {@endtemplate}
/// {@macro pulumi_index_get_organization_get_organization_args_doc}
class const GetOrganizationArgs({
  final pulumi.Input<GetOrganizationFilter?>? filter,
  final pulumi.Input<String?>? organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetOrganizationFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'organizationId': ?organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetOrganizationFilter.fromMap,
      ),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
