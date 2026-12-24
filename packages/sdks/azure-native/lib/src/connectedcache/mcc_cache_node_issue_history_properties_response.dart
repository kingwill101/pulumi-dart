// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mcc_issue_response.dart';

/// Mcc cache node resource issue history properties.
class const MccCacheNodeIssueHistoryPropertiesResponse({
  /// Mcc cache node resource Id.
  required final pulumi.Input<String> cacheNodeId,

  /// Mcc customer resource Id.
  required final pulumi.Input<String> customerId,

  /// Cache node resource issue details history.
  final pulumi.Input<List<MccIssueResponse>?>? mccIssueHistory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheNodeId': cacheNodeId,
      'customerId': customerId,
      'mccIssueHistory':
          ?pulumi.Input.mapOptionalInputValue<
            List<MccIssueResponse>,
            List<Map<String, dynamic>>
          >(
            mccIssueHistory,
            (value) =>
                pulumi.Input.encodeList<MccIssueResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheNodeId: pulumi.decodeInput(map['cacheNodeId'], pulumi.decodeString),
      customerId: pulumi.decodeInput(map['customerId'], pulumi.decodeString),
      mccIssueHistory: pulumi.decodeOptionalInput(
        map['mccIssueHistory'],
        (value) => pulumi.decodeObjectList(value, MccIssueResponse.fromMap),
      ),
    );
  }
}
