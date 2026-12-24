// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_encryption.dart';

/// NetApp elastic account properties
class const ElasticAccountProperties({
  /// Encryption settings
  final pulumi.Input<ElasticEncryption?>? encryption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        ElasticEncryption.fromMap,
      ),
    );
  }
}
