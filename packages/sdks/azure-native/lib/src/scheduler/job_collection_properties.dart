// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_collection_quota.dart';
import 'job_collection_state.dart';
import 'sku.dart';

class const JobCollectionProperties({
  /// Gets or sets the job collection quota.
  final pulumi.Input<JobCollectionQuota?>? quota,

  /// Gets or sets the SKU.
  final pulumi.Input<Sku?>? sku,

  /// Gets or sets the state.
  final pulumi.Input<JobCollectionState?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'quota':
          ?pulumi.Input.mapOptionalInputValue<
            JobCollectionQuota,
            Map<String, dynamic>
          >(quota, (value) => value.toMap()),
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'state': ?pulumi.Input.mapOptionalInputValue<JobCollectionState, String>(
        state,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      quota: pulumi.decodeOptionalObjectInput(
        map['quota'],
        JobCollectionQuota.fromMap,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        JobCollectionState.fromValue,
      ),
    );
  }
}
