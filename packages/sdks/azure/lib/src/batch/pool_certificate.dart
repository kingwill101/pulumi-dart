// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolCertificate({
  /// The ID of the Batch Pool.
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> storeLocation,
  final pulumi.Input<String?>? storeName,
  final pulumi.Input<List<String>?>? visibilities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'storeLocation': storeLocation,
      'storeName': ?storeName,
      'visibilities': ?visibilities,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      storeLocation: pulumi.decodeInput(
        map['storeLocation'],
        pulumi.decodeString,
      ),
      storeName: pulumi.decodeOptionalInput(
        map['storeName'],
        pulumi.decodeString,
      ),
      visibilities: pulumi.decodeOptionalInput(
        map['visibilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
