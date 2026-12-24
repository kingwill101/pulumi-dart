// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// A group of edu domains scoped to an Entra tenant.
class const DomainGroupResponse({
  /// The edu domain names in this group.
  required final pulumi.Input<List<String>> domainNames,

  /// Failure detail when state is Failed or ActionRequired. Omitted otherwise.
  required final pulumi.Input<ErrorDetailResponse> failureReason,

  /// The assessment state of this domain group.
  required final pulumi.Input<String> state,

  /// The Entra tenant ID that owns these domains. Defaults to the caller's tenant if omitted.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainNames': domainNames,
      'failureReason':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            failureReason,
            (value) => value.toMap(),
          ),
      'state': state,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainNames: pulumi.decodeInput(
        map['domainNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      failureReason: pulumi.decodeObjectInput(
        map['failureReason'],
        ErrorDetailResponse.fromMap,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
