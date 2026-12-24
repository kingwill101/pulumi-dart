// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceManagedServerCaCaCert({
  /// The certificates that form the CA chain, from leaf to root order
  required final pulumi.Input<List<String>> certificates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'certificates': certificates};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificates: pulumi.decodeInput(
        map['certificates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
