// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_parts_response.dart';

/// A dashboard lens.
class const DashboardLensResponse({
  /// The dashboard len's metadata.
  final pulumi.Input<dynamic>? metadata,

  /// The lens order.
  required final pulumi.Input<int> order,

  /// The dashboard parts.
  required final pulumi.Input<List<DashboardPartsResponse>> parts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadata': ?metadata,
      'order': order,
      'parts':
          pulumi.Input.mapInputValue<
            List<DashboardPartsResponse>,
            List<Map<String, dynamic>>
          >(
            parts,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardPartsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      order: pulumi.decodeInput(map['order'], pulumi.decodeInt),
      parts: pulumi.decodeInput(
        map['parts'],
        (value) =>
            pulumi.decodeObjectList(value, DashboardPartsResponse.fromMap),
      ),
    );
  }
}
