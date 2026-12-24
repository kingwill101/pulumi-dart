// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workers_custom_domain_filter.dart';

/// {@template pulumi_index_get_workers_custom_domain_get_workers_custom_domain_args_doc}
/// Arguments for getWorkersCustomDomain.
/// {@endtemplate}
/// {@macro pulumi_index_get_workers_custom_domain_get_workers_custom_domain_args_doc}
class const GetWorkersCustomDomainArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// ID of the domain.
  final pulumi.Input<String?>? domainId,
  final pulumi.Input<GetWorkersCustomDomainFilter?>? filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'domainId': ?domainId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetWorkersCustomDomainFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      domainId: pulumi.decodeOptionalInput(
        map['domainId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetWorkersCustomDomainFilter.fromMap,
      ),
    );
  }
}
