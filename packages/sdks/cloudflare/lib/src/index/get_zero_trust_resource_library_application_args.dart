// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_resource_library_application_filter.dart';

/// {@template pulumi_index_get_zero_trust_resource_library_application_get_zero_trust_resource_library_application_args_doc}
/// Arguments for getZeroTrustResourceLibraryApplication.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_resource_library_application_get_zero_trust_resource_library_application_args_doc}
class const GetZeroTrustResourceLibraryApplicationArgs({
  required final pulumi.Input<String> accountId,
  final pulumi.Input<GetZeroTrustResourceLibraryApplicationFilter?>? filter,

  /// Numeric identifier for the application.
  final pulumi.Input<int?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustResourceLibraryApplicationFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'id': ?id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustResourceLibraryApplicationFilter.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeInt),
    );
  }
}
