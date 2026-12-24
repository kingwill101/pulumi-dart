// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPoolCertificate({
  /// The Batch pool ID.
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> storeLocation,
  required final pulumi.Input<String> storeName,
  required final pulumi.Input<List<String>> visibilities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'storeLocation': storeLocation,
      'storeName': storeName,
      'visibilities': visibilities,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      storeLocation: pulumi.decodeInput(
        map['storeLocation'],
        pulumi.decodeString,
      ),
      storeName: pulumi.decodeInput(map['storeName'], pulumi.decodeString),
      visibilities: pulumi.decodeInput(
        map['visibilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
