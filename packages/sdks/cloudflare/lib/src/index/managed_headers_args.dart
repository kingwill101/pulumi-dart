// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_headers_managed_request_header.dart';
import 'managed_headers_managed_response_header.dart';

/// {@template pulumi_index_managed_headers_managed_headers_args_doc}
/// The set of arguments for ManagedHeaders.
/// {@endtemplate}
/// {@macro pulumi_index_managed_headers_managed_headers_args_doc}
class const ManagedHeadersArgs({
  /// The list of Managed Request Transforms.
  final pulumi.Input<List<ManagedHeadersManagedRequestHeader>?>?
  managedRequestHeaders,

  /// The list of Managed Response Transforms.
  final pulumi.Input<List<ManagedHeadersManagedResponseHeader>?>?
  managedResponseHeaders,

  /// The unique ID of the zone.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedRequestHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedHeadersManagedRequestHeader>,
            List<Map<String, dynamic>>
          >(
            managedRequestHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedHeadersManagedRequestHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managedResponseHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedHeadersManagedResponseHeader>,
            List<Map<String, dynamic>>
          >(
            managedResponseHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedHeadersManagedResponseHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedRequestHeaders: pulumi.decodeOptionalInput(
        map['managedRequestHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedHeadersManagedRequestHeader.fromMap,
        ),
      ),
      managedResponseHeaders: pulumi.decodeOptionalInput(
        map['managedResponseHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedHeadersManagedResponseHeader.fromMap,
        ),
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
