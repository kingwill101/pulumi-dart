// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TsecretNum1({
  final pulumi.Input<double?>? secretX,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretX': ?secretX,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretX: pulumi.decodeOptionalInput(map['secretX'], pulumi.decodeNumber),
    );
  }
}
