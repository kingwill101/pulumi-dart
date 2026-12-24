// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'unique_key_response.dart';

/// The unique key policy configuration for specifying uniqueness constraints on documents in the collection in the Azure Cosmos DB service.
class const UniqueKeyPolicyResponse({
  /// List of unique keys on that enforces uniqueness constraint on documents in the collection in the Azure Cosmos DB service.
  final pulumi.Input<List<UniqueKeyResponse>?>? uniqueKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'uniqueKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<UniqueKeyResponse>,
            List<Map<String, dynamic>>
          >(
            uniqueKeys,
            (value) =>
                pulumi.Input.encodeList<
                  UniqueKeyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      uniqueKeys: pulumi.decodeOptionalInput(
        map['uniqueKeys'],
        (value) => pulumi.decodeObjectList(value, UniqueKeyResponse.fromMap),
      ),
    );
  }
}
