// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'live_shares_usage_data_response.dart';

/// File shares usage result.
class const FileShareUsageDataOutputResponse({
  /// File share usage data for active file shares.
  required final pulumi.Input<LiveSharesUsageDataResponse> liveShares,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'liveShares':
          pulumi.Input.mapInputValue<
            LiveSharesUsageDataResponse,
            Map<String, dynamic>
          >(liveShares, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      liveShares: pulumi.decodeObjectInput(
        map['liveShares'],
        LiveSharesUsageDataResponse.fromMap,
      ),
    );
  }
}
