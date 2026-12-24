// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_producer_data_shares_data_share.dart';

/// Result data returned by getProducerDataShares.
class const GetProducerDataSharesResult({
  /// An array of all data shares in the producer. See `dataShares` below.
  final List<GetProducerDataSharesDataShare>? dataShares,

  /// Producer ARN.
  final String? id,

  /// ARN of the producer.
  final String? producerArn,
  final String? region,
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataShares': ?switch (dataShares) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetProducerDataSharesDataShare,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'producerArn': ?producerArn,
      'region': ?region,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataShares: pulumi.decodeOptional(
        map['dataShares'],
        (value) => pulumi.decodeObjectList(
          value,
          GetProducerDataSharesDataShare.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      producerArn: pulumi.decodeOptional(
        map['producerArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
