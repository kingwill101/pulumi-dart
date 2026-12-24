// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_transforms_managed_request_header.dart';
import 'managed_transforms_managed_response_header.dart';

/// {@template pulumi_index_managed_transforms_managed_transforms_args_doc}
/// The set of arguments for ManagedTransforms.
/// {@endtemplate}
/// {@macro pulumi_index_managed_transforms_managed_transforms_args_doc}
class const ManagedTransformsArgs({
  /// The list of Managed Request Transforms.
  final pulumi.Input<List<ManagedTransformsManagedRequestHeader>?>?
  managedRequestHeaders,

  /// The list of Managed Response Transforms.
  final pulumi.Input<List<ManagedTransformsManagedResponseHeader>?>?
  managedResponseHeaders,

  /// The unique ID of the zone.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedRequestHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedTransformsManagedRequestHeader>,
            List<Map<String, dynamic>>
          >(
            managedRequestHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedTransformsManagedRequestHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managedResponseHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedTransformsManagedResponseHeader>,
            List<Map<String, dynamic>>
          >(
            managedResponseHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedTransformsManagedResponseHeader,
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
          ManagedTransformsManagedRequestHeader.fromMap,
        ),
      ),
      managedResponseHeaders: pulumi.decodeOptionalInput(
        map['managedResponseHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedTransformsManagedResponseHeader.fromMap,
        ),
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
