// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_collection_quota_response.dart';
import 'sku_response.dart';

class const JobCollectionPropertiesResponse({
  /// Gets or sets the job collection quota.
  final pulumi.Input<JobCollectionQuotaResponse?>? quota,

  /// Gets or sets the SKU.
  final pulumi.Input<SkuResponse?>? sku,

  /// Gets or sets the state.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'quota':
          ?pulumi.Input.mapOptionalInputValue<
            JobCollectionQuotaResponse,
            Map<String, dynamic>
          >(quota, (value) => value.toMap()),
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            SkuResponse,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      quota: pulumi.decodeOptionalObjectInput(
        map['quota'],
        JobCollectionQuotaResponse.fromMap,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], SkuResponse.fromMap),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
