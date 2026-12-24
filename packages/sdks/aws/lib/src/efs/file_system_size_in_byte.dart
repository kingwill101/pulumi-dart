// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FileSystemSizeInByte({
  /// The latest known metered size (in bytes) of data stored in the file system.
  final pulumi.Input<int?>? value,

  /// The latest known metered size (in bytes) of data stored in the Infrequent Access storage class.
  final pulumi.Input<int?>? valueInIa,

  /// The latest known metered size (in bytes) of data stored in the Standard storage class.
  final pulumi.Input<int?>? valueInStandard,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': ?value,
      'valueInIa': ?valueInIa,
      'valueInStandard': ?valueInStandard,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeInt),
      valueInIa: pulumi.decodeOptionalInput(map['valueInIa'], pulumi.decodeInt),
      valueInStandard: pulumi.decodeOptionalInput(
        map['valueInStandard'],
        pulumi.decodeInt,
      ),
    );
  }
}
